// Export every analyzed function of the GoldHEN kpayload as C + JSON index.
// Usage: analyzeHeadless <proj> <name> -import kpayload.elfwrap -scriptPath <this dir>
//        -postScript ExportGoldHEN.java <outputDir> -readOnly -deleteProject

import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.Address;
import java.io.*;
import java.util.*;

public class ExportGoldHEN extends GhidraScript {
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

    private static String safe(String s) {
        return s.replaceAll("[^A-Za-z0-9_.-]", "_");
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        File outDir = new File(args.length > 0 ? args[0] : "decompiled");
        File fnDir = new File(outDir, "functions");
        fnDir.mkdirs();

        DecompInterface dec = new DecompInterface();
        dec.setOptions(new DecompileOptions());
        dec.toggleCCode(true);
        dec.toggleSyntaxTree(true);
        if (!dec.openProgram(currentProgram)) {
            println("decompiler open failed: " + dec.getLastMessage());
            return;
        }

        FunctionManager fm = currentProgram.getFunctionManager();
        List<Function> funcs = new ArrayList<>();
        for (Function f : fm.getFunctions(true)) funcs.add(f);
        funcs.sort(Comparator.comparing(a -> a.getEntryPoint().toString()));

        StringBuilder all = new StringBuilder();
        StringBuilder index = new StringBuilder();
        index.append("{\n  \"program\": \"").append(esc(currentProgram.getName())).append("\",\n");
        index.append("  \"executable_sha256\": \"").append(esc(currentProgram.getExecutableSHA256())).append("\",\n");
        index.append("  \"image_base\": \"").append(esc(currentProgram.getImageBase().toString())).append("\",\n");
        index.append("  \"function_count\": ").append(funcs.size()).append(",\n");
        index.append("  \"functions\": [\n");

        int ok = 0, failed = 0;
        for (int i = 0; i < funcs.size(); i++) {
            Function f = funcs.get(i);
            if (monitor.isCancelled()) break;
            Address ep = f.getEntryPoint();
            String addr = ep.toString();
            String name = f.getName();
            String c = null;
            try {
                DecompileResults res = dec.decompileFunction(f, 45, monitor);
                if (res != null && res.decompileCompleted() && res.getDecompiledFunction() != null) {
                    c = res.getDecompiledFunction().getC();
                }
            } catch (Exception e) {
                c = null;
            }
            if (c == null) {
                c = "/* decompilation failed for " + name + " at " + addr + " */\n";
                failed++;
            } else ok++;

            String file = String.format("%s_%s.c", addr.replace("0x", ""), safe(name));
            try (Writer w = new FileWriter(new File(fnDir, file))) {
                w.write("// " + name + " @ " + addr + "\n");
                w.write("// " + f.getPrototypeString(false, false) + "\n\n");
                w.write(c);
            }

            all.append("\n/* ===== ").append(name).append(" @ ").append(addr).append(" ===== */\n");
            all.append(c).append("\n");

            List<String> callees = new ArrayList<>();
            for (Function callee : f.getCalledFunctions(monitor)) callees.add(callee.getEntryPoint().toString());
            Collections.sort(callees);
            List<String> callers = new ArrayList<>();
            for (Function caller : f.getCallingFunctions(monitor)) callers.add(caller.getEntryPoint().toString());
            Collections.sort(callers);

            if (i > 0) index.append(",\n");
            index.append("    {\"address\": \"").append(esc(addr)).append("\",");
            index.append(" \"name\": \"").append(esc(name)).append("\",");
            index.append(" \"signature\": \"").append(esc(f.getPrototypeString(false, false))).append("\",");
            index.append(" \"body_bytes\": ").append(f.getBody().getNumAddresses()).append(",");
            index.append(" \"file\": \"").append(esc(file)).append("\",");
            index.append(" \"callees\": [");
            for (int k = 0; k < callees.size(); k++) { if (k > 0) index.append(","); index.append("\"").append(esc(callees.get(k))).append("\""); }
            index.append("], \"callers\": [");
            for (int k = 0; k < callers.size(); k++) { if (k > 0) index.append(","); index.append("\"").append(esc(callers.get(k))).append("\""); }
            index.append("]}");

            if ((i + 1) % 100 == 0) println("exported " + (i + 1) + "/" + funcs.size());
        }

        index.append("\n  ]\n}\n");
        try (Writer w = new FileWriter(new File(outDir, "index.json"))) { w.write(index.toString()); }
        try (Writer w = new FileWriter(new File(outDir, "all_functions.c"))) { w.write(all.toString()); }
        println("EXPORT_DONE ok=" + ok + " failed=" + failed + " total=" + funcs.size() + " out=" + outDir.getAbsolutePath());
        dec.dispose();
    }
}
