package com.tomergamertv.overnight;

import net.minecraft.ChatFormatting;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.level.gamerules.GameRules;

import java.util.HashMap;
import java.util.Map;

public class SleepAccelerationHandler {
    private static boolean isSleepingState = false;
    private static final Map<ServerLevel, Integer> originalTickSpeeds = new HashMap<>();
    private static final Map<ServerLevel, Integer> originalFireRadius = new HashMap<>();

    public static boolean isSleepActive() {
        return isSleepingState;
    }

    public static void tick(MinecraftServer server) {
        boolean anySleeping = false;
        for (ServerPlayer player : server.getPlayerList().getPlayers()) {
            if (player.isSleeping()) {
                anySleeping = true;
                break;
            }
        }

        if (anySleeping) {
            if (!isSleepingState) {
                // Sleep started!
                isSleepingState = true;
                originalTickSpeeds.clear();
                originalFireRadius.clear();

                int plantRate = OvernightConfig.plantRate;
                boolean plantsEnabled = OvernightConfig.plantsEnabled;

                for (ServerLevel level : server.getAllLevels()) {
                    int originalSpeed = (Integer) level.getGameRules().get(GameRules.RANDOM_TICK_SPEED);
                    int originalFire = (Integer) level.getGameRules().get(GameRules.FIRE_SPREAD_RADIUS_AROUND_PLAYER);

                    originalTickSpeeds.put(level, originalSpeed);
                    originalFireRadius.put(level, originalFire);

                    // Safety: set fire spread radius to 0 to disable fire tick while accelerated
                    level.getGameRules().set(GameRules.FIRE_SPREAD_RADIUS_AROUND_PLAYER, 0, server);

                    if (plantsEnabled) {
                        int newSpeed = originalSpeed * plantRate;
                        level.getGameRules().set(GameRules.RANDOM_TICK_SPEED, newSpeed, server);
                    }
                }

                if (plantsEnabled) {
                    server.getPlayerList().broadcastSystemMessage(
                        Component.literal("[☽ Overnight] Growing crops & trees at " + plantRate + "x speed!").withStyle(ChatFormatting.GREEN),
                        false
                    );
                } else if (OvernightConfig.mobsEnabled) {
                    server.getPlayerList().broadcastSystemMessage(
                        Component.literal("[☽ Overnight] Accelerating animal growth at " + OvernightConfig.mobRate + "x speed!").withStyle(ChatFormatting.GREEN),
                        false
                    );
                }
            }
        } else {
            if (isSleepingState) {
                // Sleep stopped!
                isSleepingState = false;

                for (ServerLevel level : server.getAllLevels()) {
                    Integer originalSpeed = originalTickSpeeds.get(level);
                    Integer originalFire = originalFireRadius.get(level);

                    if (originalSpeed != null) {
                        level.getGameRules().set(GameRules.RANDOM_TICK_SPEED, originalSpeed, server);
                    }
                    if (originalFire != null) {
                        level.getGameRules().set(GameRules.FIRE_SPREAD_RADIUS_AROUND_PLAYER, originalFire, server);
                    }
                }

                originalTickSpeeds.clear();
                originalFireRadius.clear();

                server.getPlayerList().broadcastSystemMessage(
                    Component.literal("[☽ Overnight] Good morning! Growth speed restored.").withStyle(ChatFormatting.GRAY, ChatFormatting.ITALIC),
                    false
                );
            }
        }
    }
}
