package com.tomergamertv.overnight.mixin;

import com.tomergamertv.overnight.OvernightConfig;
import com.tomergamertv.overnight.SleepAccelerationHandler;
import net.minecraft.world.entity.AgeableMob;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

@Mixin(AgeableMob.class)
public abstract class AgeableMobMixin {
    @Shadow public abstract int getAge();
    @Shadow public abstract void setAge(int age);
    @Shadow public abstract boolean isBaby();

    @Inject(method = "aiStep", at = @At("HEAD"))
    private void onAiStep(CallbackInfo ci) {
        AgeableMob mob = (AgeableMob) (Object) this;
        // Only run on the server side
        if (mob.level() != null && !mob.level().isClientSide()) {
            if (this.isBaby() && SleepAccelerationHandler.isSleepActive() && OvernightConfig.mobsEnabled) {
                int age = this.getAge();
                // Since aiStep already adds 1 to age, we add (mobRate - 1)
                int newAge = age + (OvernightConfig.mobRate - 1);
                if (newAge > 0) {
                    newAge = 0;
                }
                this.setAge(newAge);
            }
        }
    }
}
