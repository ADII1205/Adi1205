// Calculate realized margin using integer minor units (e.g. paise).
use std::{env, process};
fn margin(revenue: i64, product: i64, shipping: i64, returns: i64) -> i128 {
    i128::from(revenue) - i128::from(product) - i128::from(shipping) - i128::from(returns)
}
fn main() {
    let args: Vec<_> = env::args().skip(1).collect();
    let values: Result<Vec<i64>, _> = args.iter().map(|s| s.parse::<i64>()).collect();
    match values {
        Ok(v) if v.len() == 4 && v.iter().all(|&n| n >= 0) =>
            println!("{}", margin(v[0], v[1], v[2], v[3])),
        _ => { eprintln!("usage: margin REVENUE PRODUCT SHIPPING RETURN_COST (minor units)"); process::exit(2); }
    }
}
#[cfg(test)]
mod tests {
    use super::*;
    #[test] fn profit() { assert_eq!(margin(130000, 80000, 13000, 7000), 30000); }
    #[test] fn loss() { assert_eq!(margin(100, 80, 30, 10), -20); }
}
