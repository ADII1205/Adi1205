import java.math.BigDecimal;
import java.math.RoundingMode;

public class ParcelWeight {
    // cm, kg, and a carrier-supplied volumetric divisor (cm³/kg).
    static BigDecimal billable(BigDecimal l, BigDecimal w, BigDecimal h,
                               BigDecimal actual, BigDecimal divisor) {
        for (BigDecimal value : new BigDecimal[]{l,w,h,actual,divisor}) {
            if (value.signum() <= 0) throw new IllegalArgumentException("values must be positive");
        }
        BigDecimal volume = l.multiply(w).multiply(h);
        BigDecimal dimensional = volume.divide(divisor, 12, RoundingMode.UP);
        return actual.max(dimensional).multiply(BigDecimal.valueOf(2))
                .setScale(0, RoundingMode.CEILING).divide(BigDecimal.valueOf(2));
    }
    public static void main(String[] args) {
        if (args.length != 5) { System.err.println("usage: ParcelWeight L W H ACTUAL_KG DIVISOR"); System.exit(2); }
        try {
            BigDecimal[] v = new BigDecimal[5];
            for (int i = 0; i < v.length; i++) v[i] = new BigDecimal(args[i]);
            System.out.println(billable(v[0],v[1],v[2],v[3],v[4]).toPlainString());
        } catch (IllegalArgumentException | ArithmeticException e) {
            System.err.println(e.getMessage()); System.exit(2);
        }
    }
}
