package io.github.kal429.kfupmsorter;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

/** Where the app keeps its files on each operating system. */
public final class AppDirs {
    private AppDirs() {}

    public static final String APP_NAME = "Blackboard Sorter";
    /** What the app was called up to version 1.2.0. */
    static final String OLD_APP_NAME = "KFUPM Sorter Desktop";

    public enum OS { WINDOWS, MAC, OTHER }

    public static final OS OS_TYPE;
    static {
        String n = System.getProperty("os.name", "").toLowerCase();
        OS_TYPE = n.contains("win") ? OS.WINDOWS : (n.contains("mac") || n.contains("darwin")) ? OS.MAC : OS.OTHER;
    }

    public static Path home() { return Paths.get(System.getProperty("user.home")); }

    /** Settings, log and the downloaded catalog. Never inside the program folder. */
    public static Path dataDir() {
        String override = System.getProperty("kfupmsorter.data");   // used by the tests
        Path p;
        if (override != null) {
            p = Paths.get(override);
        } else if (OS_TYPE == OS.WINDOWS) {
            String appData = System.getenv("APPDATA");
            p = settingsFolder(appData != null ? Paths.get(appData) : home().resolve("AppData").resolve("Roaming"), APP_NAME, OLD_APP_NAME);
        } else if (OS_TYPE == OS.MAC) {
            p = settingsFolder(home().resolve("Library").resolve("Application Support"), APP_NAME, OLD_APP_NAME);
        } else {
            p = settingsFolder(home().resolve(".config"), "blackboard-sorter", "kfupm-sorter-desktop");
        }
        try { Files.createDirectories(p); } catch (IOException ignored) { }
        return p;
    }

    /**
     * People who used the app under its old name keep their existing settings folder, so nothing
     * is lost, and an old copy that is still running shares the same locks. Everyone else gets the new name.
     */
    static Path settingsFolder(Path base, String name, String oldName) {
        Path now = base.resolve(name), old = base.resolve(oldName);
        return !Files.exists(now) && Files.isDirectory(old) ? old : now;
    }

    public static Path defaultWatchFolder() { return home().resolve("Downloads"); }

    public static Path rulesFile()    { return dataDir().resolve("rules.json"); }
    public static Path settingsFile() { return dataDir().resolve("settings.json"); }
    public static Path logFile()      { return dataDir().resolve("sorter.log"); }
    public static Path lastRunFile()  { return dataDir().resolve("lastrun.txt"); }
    public static Path catalogFile()  { return dataDir().resolve("courses.json"); }

    /** rules.json of the Windows PowerShell edition, imported on first start. */
    public static Path powershellEditionRules() {
        String appData = System.getenv("APPDATA");
        if (OS_TYPE != OS.WINDOWS || appData == null) return null;
        return Paths.get(appData, "KFUPM Sorter", "rules.json");
    }

    /** Heartbeat of the PowerShell edition, to warn when both editions sort the same folder. */
    public static Path powershellEditionHeartbeat() {
        String appData = System.getenv("APPDATA");
        if (OS_TYPE != OS.WINDOWS || appData == null) return null;
        return Paths.get(appData, "KFUPM Sorter", "lastrun.txt");
    }
}
