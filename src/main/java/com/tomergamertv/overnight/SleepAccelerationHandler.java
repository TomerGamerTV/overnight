package com.tomergamertv.overnight;

import net.minecraft.ChatFormatting;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;

public class SleepAccelerationHandler {
    private static boolean isSleepingState = false;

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

                int plantRate = OvernightConfig.plantRate;
                boolean plantsEnabled = OvernightConfig.plantsEnabled;

                if (plantsEnabled) {
                    Component msg = Component.literal("[☽ Overnight] Growing crops & trees at " + plantRate + "x speed!").withStyle(ChatFormatting.GREEN);
                    for (ServerPlayer player : server.getPlayerList().getPlayers()) {
                        player.sendSystemMessage(msg, true);
                    }
                } else if (OvernightConfig.mobsEnabled) {
                    Component msg = Component.literal("[☽ Overnight] Accelerating animal growth at " + OvernightConfig.mobRate + "x speed!").withStyle(ChatFormatting.GREEN);
                    for (ServerPlayer player : server.getPlayerList().getPlayers()) {
                        player.sendSystemMessage(msg, true);
                    }
                }
            }
        } else {
            if (isSleepingState) {
                // Sleep stopped!
                isSleepingState = false;

                Component msg = Component.literal("[☽ Overnight] Good morning! Growth speed restored.").withStyle(ChatFormatting.GRAY, ChatFormatting.ITALIC);
                for (ServerPlayer player : server.getPlayerList().getPlayers()) {
                    player.sendSystemMessage(msg, true);
                }
            }
        }
    }
}
