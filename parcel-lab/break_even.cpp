// Estimate required selling price under a return-to-origin rate.
#include <cmath>
#include <iomanip>
#include <iostream>
#include <stdexcept>
double break_even(double product, double shipping, double rto_fee, double rto_rate, double ads) {
    // Returned inventory is assumed recoverable; outbound shipping and ads are paid for every order.
    return product + (shipping + ads + rto_rate * rto_fee) / (1.0 - rto_rate);
}
int main(int argc, char** argv) {
    if (argc != 6) { std::cerr << "usage: break_even PRODUCT SHIPPING RTO_FEE RTO_RATE ADS\n"; return 2; }
    try {
        double v[5];
        for (int i = 0; i < 5; ++i) {
            std::size_t end = 0;
            v[i] = std::stod(argv[i + 1], &end);
            if (argv[i + 1][end] || !std::isfinite(v[i]) || v[i] < 0) throw std::invalid_argument("invalid number");
        }
        if (v[3] >= 1) throw std::invalid_argument("rate must be below 1");
        double price = break_even(v[0], v[1], v[2], v[3], v[4]);
        if (!std::isfinite(price)) throw std::invalid_argument("price overflow");
        std::cout << std::fixed << std::setprecision(2) << std::ceil(price * 100) / 100 << '\n';
    } catch (const std::exception& e) { std::cerr << e.what() << '\n'; return 2; }
}
