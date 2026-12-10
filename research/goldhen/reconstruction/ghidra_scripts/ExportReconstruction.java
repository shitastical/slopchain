// Export a complete reconstruction database for the GoldHEN kpayload.
// Usage:
//   analyzeHeadless <proj> <name> -import kpayload.elfwrap \
//     -scriptPath reconstruction/ghidra_scripts \
//     -postScript ExportReconstruction.java <outDir> -readOnly -deleteProject

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.block.BasicBlockModel;
import ghidra.program.model.block.CodeBlock;
import ghidra.program.model.block.CodeBlockIterator;
import ghidra.program.model.listing.Data;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolType;
import ghidra.util.task.TaskMonitor;

import java.io.File;
import java.io.FileWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public class ExportReconstruction extends GhidraScript {
    private static String esc(String s) {
        if (s == null) return "";
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '\\': b.append("\\\\"); break;
                case '"': b.append("\\\""); break;
                case '\n': b.append("\\n"); break;
                case '\r': b.append("\\r"); break;
                case '\t': b.append("\\t"); break;
                default:
                    if (c < 0x20) b.append(String.format("\\u%04x", (int) c));
                    else b.append(c);
            }
        }
        return b.toString();
    }

    private static void jsonList(StringBuilder out, Iterable<String> values) {
        out.append("[");
        boolean first = true;
        for (String value : values) {
            if (!first) out.append(",");
            first = false;
            out.append("\"").append(esc(value)).append("\"");
        }
        out.append("]");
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
        StringBuilder out = new StringBuilder();
        out.append("{\n");
        out.append("  \"program\": \"").append(esc(currentProgram.getName())).append("\",\n");
        out.append("  \"sha256\": \"").append(esc(currentProgram.getExecutableSHA256())).append("\",\n");
        out.append("  \"image_base\": \"").append(esc(currentProgram.getImageBase().toString())).append("\",\n");
        out.append("  \"function_count\": ").append(funcs.size()).append(",\n");
        out.append("  \"functions\": [\n");

        int written = 0;
        for (Function f : funcs) {
            if (monitor.isCancelled()) break;
            Address ep = f.getEntryPoint();
            String addr = ep.toString();
            if (written > 0) out.append(",\n");
            written++;

            Set<String> strings = new LinkedHashSet<>();
            Set<String> dataRefs = new LinkedHashSet<>();
            Set<String> constants = new LinkedHashSet<>();
            int instructionCount = 0;

            InstructionIterator ii = currentProgram.getListing().getInstructions(f.getBody(), true);
            while (ii.hasNext()) {
                Instruction ins = ii.next();
                instructionCount++;

                for (Reference ref : ins.getReferencesFrom()) {
                    Address to = ref.getToAddress();
                    if (to == null) continue;
                    Data data = getDataAt(to);
                    if (data != null) {
                        Object value = data.getValue();
                        if (value instanceof String) {
                            String s = (String) value;
                            if (s.length() >= 4) strings.add(s);
                        }
                    }
                    Symbol sym = currentProgram.getSymbolTable().getPrimarySymbol(to);
                    if (sym != null && sym.getSymbolType() != SymbolType.FUNCTION
                            && !sym.getName().startsWith("LAB_")) {
                        dataRefs.add(sym.getName());
                    }
                }

                for (int op = 0; op < ins.getNumOperands() && op < 4; op++) {
                    Object[] objects = ins.getOpObjects(op);
                    for (Object object : objects) {
                        if (object instanceof Scalar) {
                            long value = ((Scalar) object).getUnsignedValue();
                            if (value > 0xFFFF) constants.add(String.format("0x%x", value));
                        }
                    }
                }
            }

            int blockCount = -1;
            try {
                CodeBlockIterator bi = blocks.getCodeBlocksContaining(f.getBody(), monitor);
                blockCount = 0;
                while (bi.hasNext()) {
                    CodeBlock block = bi.next();
                    if (block != null) blockCount++;
                }
            } catch (Exception ignored) {
                blockCount = -1;
            }

            List<String> callees = new ArrayList<>();
            for (Function callee : f.getCalledFunctions(monitor)) callees.add(callee.getEntryPoint().toString());
            Collections.sort(callees);
            List<String> callers = new ArrayList<>();
            for (Function caller : f.getCallingFunctions(monitor)) callers.add(caller.getEntryPoint().toString());
            Collections.sort(callers);

            out.append("    {\"address\": \"").append(esc(addr)).append("\",");
            out.append(" \"ghidra_name\": \"").append(esc(f.getName())).append("\",");
            out.append(" \"signature\": \"").append(esc(f.getPrototypeString(false, false))).append("\",");
            out.append(" \"body_bytes\": ").append(f.getBody().getNumAddresses()).append(",");
            out.append(" \"instruction_count\": ").append(instructionCount).append(",");
            out.append(" \"block_count\": ").append(blockCount).append(",");
            out.append(" \"thunk\": ").append(f.isThunk()).append(",");
            out.append(" \"external\": ").append(f.isExternal()).append(",");
            out.append(" \"callers\": ");
            jsonList(out, callers);
            out.append(", \"callees\": ");
            jsonList(out, callees);
            out.append(", \"strings\": ");
            jsonList(out, strings);
            out.append(", \"data_refs\": ");
            jsonList(out, dataRefs);
            out.append(", \"constants\": ");
            jsonList(out, constants);
            out.append("}");
        }

        out.append("\n  ]\n}\n");
        try (Writer w = new FileWriter(new File(outDir, "functions.json"))) {
            w.write(out.toString());
        }
        println("RECON_EXPORT_DONE functions=" + written + " out=" + outDir.getAbsolutePath());
    }
}
