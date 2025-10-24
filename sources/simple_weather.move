module hey::weather_alert;

use std::string;
use sui::event;
use weather::weather;

/// イベント構造体
public struct HotEvent has copy, drop, store {
    message: string::String,
    temperature: u64,
}

/// Weatherオブジェクトを読み取って条件チェック
public fun check_and_emit(weather_obj: &weather::Weather, _ctx: &mut TxContext) {
    let temp = weather::get_temp(weather_obj);

    if (temp >= 20) {
        // 🌡️ 20度以上ならイベント発火
        let message = b"It's hot today".to_string();
        let event_data = HotEvent {
            message,
            temperature: temp,
        };
        event::emit(event_data);
    };
}
