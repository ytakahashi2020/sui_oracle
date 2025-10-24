// module hey::simple_weather;

// public struct Weather has key, store {
//     id: UID,
//     tokyo: u64,
// }

// /// 初期化（最初の1回だけ呼ぶ）
// public fun create(ctx: &mut TxContext) {
//     let weather = Weather {
//         id: object::new(ctx),
//         tokyo: 20, // 初期値
//     };
//     transfer::share_object(weather);
// }

// /// getter（読み取り専用）
// public fun get_temp(weather: &Weather): u64 {
//     weather.tokyo
// }
