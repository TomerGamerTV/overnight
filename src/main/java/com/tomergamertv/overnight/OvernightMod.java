package com.tomergamertv.overnight;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.commands.Commands;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import net.minecraft.network.chat.Component;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class OvernightMod implements ModInitializer {
    public static final String MOD_ID = "overnight";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        LOGGER.info("Initializing Overnight Fabric Mod for Minecraft 26.1.2");

        // Load configuration
        OvernightConfig.load();

        // Register Server Tick Event
        ServerTickEvents.START_SERVER_TICK.register(SleepAccelerationHandler::tick);

        // Register Commands
        CommandRegistrationCallback.EVENT.register((dispatcher, registryAccess, environment) -> {
            dispatcher.register(Commands.literal("overnight")
                .requires(Commands.hasPermission(Commands.LEVEL_MODERATORS)) // OP level 2
                .then(Commands.literal("toggle")
                    .then(Commands.literal("plants")
                        .executes(context -> {
                            boolean val = !OvernightConfig.plantsEnabled;
                            OvernightConfig.plantsEnabled = val;
                            OvernightConfig.save();
                            context.getSource().sendSuccess(() -> Component.literal("Overnight: Plants & Trees growth is now " + (val ? "ENABLED" : "DISABLED")), true);
                            return 1;
                        })
                    )
                    .then(Commands.literal("mobs")
                        .executes(context -> {
                            boolean val = !OvernightConfig.mobsEnabled;
                            OvernightConfig.mobsEnabled = val;
                            OvernightConfig.save();
                            context.getSource().sendSuccess(() -> Component.literal("Overnight: Animal growth is now " + (val ? "ENABLED" : "DISABLED")), true);
                            return 1;
                        })
                    )
                )
                .then(Commands.literal("rate")
                    .then(Commands.literal("plants")
                        .then(Commands.argument("value", IntegerArgumentType.integer(1))
                            .executes(context -> {
                                int rate = IntegerArgumentType.getInteger(context, "value");
                                OvernightConfig.plantRate = rate;
                                OvernightConfig.save();
                                context.getSource().sendSuccess(() -> Component.literal("Overnight: Plant growth rate set to " + rate + "x"), true);
                                return 1;
                            })
                        )
                    )
                    .then(Commands.literal("mobs")
                        .then(Commands.argument("value", IntegerArgumentType.integer(1))
                            .executes(context -> {
                                int rate = IntegerArgumentType.getInteger(context, "value");
                                OvernightConfig.mobRate = rate;
                                OvernightConfig.save();
                                context.getSource().sendSuccess(() -> Component.literal("Overnight: Animal growth rate set to " + rate + "x"), true);
                                return 1;
                            })
                        )
                    )
                )
                .then(Commands.literal("status")
                    .executes(context -> {
                        context.getSource().sendSuccess(() -> Component.literal(
                            "Overnight Status:\n" +
                            "  Plants & Trees: " + (OvernightConfig.plantsEnabled ? "ENABLED" : "DISABLED") + " (" + OvernightConfig.plantRate + "x)\n" +
                            "  Animal Growth: " + (OvernightConfig.mobsEnabled ? "ENABLED" : "DISABLED") + " (" + OvernightConfig.mobRate + "x)"
                        ), false);
                        return 1;
                    })
                )
            );
        });
    }
}
