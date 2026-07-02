package com.tomergamertv.overnight.mixin;

import com.tomergamertv.overnight.OvernightConfig;
import com.tomergamertv.overnight.SleepAccelerationHandler;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.block.*;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.chunk.LevelChunk;
import net.minecraft.world.level.chunk.LevelChunkSection;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

@Mixin(ServerLevel.class)
public class ServerLevelMixin {
    @Inject(method = "tickChunk", at = @At("TAIL"))
    private void overnight$onTickChunk(LevelChunk chunk, int randomTickSpeed, CallbackInfo ci) {
        if (SleepAccelerationHandler.isSleepActive() && OvernightConfig.plantsEnabled) {
            int plantRate = OvernightConfig.plantRate;
            if (plantRate <= 1) return;

            int additionalTicks = randomTickSpeed * (plantRate - 1);
            ServerLevel level = (ServerLevel) (Object) this;
            RandomSource random = level.getRandom();
            LevelChunkSection[] sections = chunk.getSections();

            for (int sectionIndex = 0; sectionIndex < sections.length; sectionIndex++) {
                LevelChunkSection section = sections[sectionIndex];
                if (section != null && !section.hasOnlyAir() && section.isRandomlyTickingBlocks()) {
                    for (int i = 0; i < additionalTicks; i++) {
                        int rx = random.nextInt(16);
                        int ry = random.nextInt(16);
                        int rz = random.nextInt(16);

                        BlockState state = section.getBlockState(rx, ry, rz);
                        if (state.isRandomlyTicking()) {
                            Block block = state.getBlock();
                            if (block instanceof BonemealableBlock ||
                                block instanceof SugarCaneBlock ||
                                block instanceof CactusBlock ||
                                block instanceof NetherWartBlock ||
                                block instanceof ChorusFlowerBlock) {

                                BlockPos pos = new BlockPos(
                                    chunk.getPos().getMinBlockX() + rx,
                                    level.getMinY() + (sectionIndex * 16) + ry,
                                    chunk.getPos().getMinBlockZ() + rz
                                );
                                state.randomTick(level, pos, random);
                            }
                        }
                    }
                }
            }
        }
    }
}
