package com.zim.quickcmd;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.option.KeyBinding;
import net.minecraft.client.util.InputUtil;
import net.minecraft.util.Identifier;
import org.lwjgl.glfw.GLFW;

public class QuickCmdClient implements ClientModInitializer {

    // ============================================================
    //   ВПИШИ СВОЮ КОМАНДУ ЗДЕСЬ (БЕЗ слэша в начале).
    //
    //   Пример:  "give @s minecraft:diamond 64"
    //   Пример:  "time set day"
    //   Пример:  "tp @s ~ ~10 ~"
    //
    //   Мод отправит её напрямую серверу по нажатию клавиши.
    //   Слэш в начале можно поставить — код его сам уберёт.
    // ============================================================
    private static final String COMMAND = "fill 343 81 -100 300 81 -129 minecraft:air";

    // 1.21.9+ : категория клавиши — это объект KeyBinding.Category, а не строка.
    // Перевод берётся из ключа "key.category.quickcmd.main".
    private static final KeyBinding.Category CATEGORY =
            KeyBinding.Category.create(Identifier.of("quickcmd", "main"));

    public static KeyBinding runKey;

    @Override
    public void onInitializeClient() {
        // Клавиша запуска: G (меняется в Настройки -> Управление)
        runKey = KeyBindingHelper.registerKeyBinding(new KeyBinding(
                "key.quickcmd.run",
                InputUtil.Type.KEYSYM,
                GLFW.GLFW_KEY_G,
                CATEGORY
        ));

        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            while (runKey.wasPressed()) {
                runCommand(client);
            }
        });
    }

    private static void runCommand(MinecraftClient client) {
        if (client.player == null || client.player.networkHandler == null) return;
        if (COMMAND == null || COMMAND.isBlank()) return;

        String cmd = COMMAND.trim();
        if (cmd.startsWith("/")) {
            cmd = cmd.substring(1); // убираем слэш, если он есть
        }

        // Отправляем команду напрямую серверу (без командных блоков)
        client.player.networkHandler.sendChatCommand(cmd);
    }
}
