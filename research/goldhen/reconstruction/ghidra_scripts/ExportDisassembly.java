// Export the complete instruction listing for every analyzed function.
//
// Output: <outDir>/disassembly.txt
//   # program=... sha256=... image_base=...
//   FUNC <address> <body_bytes> <instruction_count> <block_count> <ghidra_name>
//   <address>\t<hex bytes>\t<mnemonic operands>
//   ...
//   END <address>
//
// The listing is the raw material for the completeness proof in
// verify_reconstruction.py: every executable byte must belong to exactly one
// instruction of exactly one function.

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.block.BasicBlockModel;
import ghidra.program.model.block.CodeBlock;
import ghidra.program.model.block.CodeBlockIterator;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;

import java.io.File;
import java.io.FileWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

public class ExportDisassembly extends GhidraScript {
    private static String hex(byte[] bytes) {
        StringBuilder b = new StringBuilder(bytes.length * 2);
        for (byte value : bytes) {
            b.append(String.format("%02x", value & 0xff));
        }
        return b.toString();
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        File outDir = new File(args.length > 0 ? args[0] : "reconstruction/data");
        outDir.mkdirs();

        FunctionManager fm = currentProgram.getFunctionManager();
        List<Function> funcs = new ArrayList<>();
        for (Function f : fm.getFunctions(true)) funcs.add(f);
        funcs.sort(Comparator.comparing(a -> a.getEntryPoint().toString()));

        BasicBlockModel blocks = new BasicBlockModel(currentProgram);
        try (Writer w = new FileWriter(new File(outDir, "disassembly.txt"))) {
            w.write("# program=" + currentProgram.getName()
                    + " sha256=" + currentProgram.getExecutableSHA256()
                    + " image_base=" + currentProgram.getImageBase() + "\n");
            int functions = 0;
            long instructions = 0;
            for (Function f : funcs) {
                if (monitor.isCancelled()) break;
                if (f.isExternal()) continue;
                if (f.getBody().getNumAddresses() == 0) continue;
                Address ep = f.getEntryPoint();
                int blockCount = 0;
                try {
                    CodeBlockIterator bi = blocks.getCodeBlocksContaining(f.getBody(), monitor);
                    while (bi.hasNext()) {
                        CodeBlock block = bi.next();
                        if (block != null) blockCount++;
                    }
                } catch (Exception ignored) {
                    blockCount = -1;
                }
                w.write("FUNC " + ep + " " + f.getBody().getNumAddresses()
                        + " " + blockCount + " " + f.getName() + "\n");
                InstructionIterator ii =
                        currentProgram.getListing().getInstructions(f.getBody(), true);
                while (ii.hasNext()) {
                    Instruction ins = ii.next();
                    instructions++;
                    w.write(ins.getAddress() + "\t" + hex(ins.getBytes()) + "\t"
                            + ins.toString() + "\n");
                }
                w.write("END " + ep + "\n");
                functions++;
            }
            println("RECON_DISASM_DONE functions=" + functions
                    + " instructions=" + instructions
                    + " out=" + outDir.getAbsolutePath());
        }
    }
}
