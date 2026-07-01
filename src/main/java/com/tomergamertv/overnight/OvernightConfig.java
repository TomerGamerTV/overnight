package com.tomergamertv.overnight;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import net.fabricmc.loader.api.FabricLoader;

import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

public class OvernightConfig {
    private static final File CONFIG_FILE = new File(FabricLoader.getInstance().getConfigDir().toFile(), "overnight.json");
    private static final Gson GSON = new GsonBuilder().setPrettyPrinting().create();

    public static boolean plantsEnabled = true;
    public static boolean mobsEnabled = false;
    public static int plantRate = 100;
    public static int mobRate = 100;

    public static void load() {
        if (!CONFIG_FILE.exists()) {
            save();
            return;
        }
        try (FileReader reader = new FileReader(CONFIG_FILE)) {
            ConfigData data = GSON.fromJson(reader, ConfigData.class);
            if (data != null) {
                plantsEnabled = data.plantsEnabled;
                mobsEnabled = data.mobsEnabled;
                plantRate = data.plantRate;
                mobRate = data.mobRate;
            }
        } catch (IOException e) {
            OvernightMod.LOGGER.error("Failed to load config", e);
        }
    }

    public static void save() {
        try (FileWriter writer = new FileWriter(CONFIG_FILE)) {
            ConfigData data = new ConfigData();
            data.plantsEnabled = plantsEnabled;
            data.mobsEnabled = mobsEnabled;
            data.plantRate = plantRate;
            data.mobRate = mobRate;
            GSON.toJson(data, writer);
        } catch (IOException e) {
            OvernightMod.LOGGER.error("Failed to save config", e);
        }
    }

    private static class ConfigData {
        boolean plantsEnabled = true;
        boolean mobsEnabled = false;
        int plantRate = 100;
        int mobRate = 100;
    }
}
