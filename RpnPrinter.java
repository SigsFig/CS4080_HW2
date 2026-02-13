// RpnPrinter.java
class RpnPrinter implements Expr.Visitor<String> {

    String print(Expr expr) {
        return expr.accept(this);
    }

    @Override
    public String visitLiteralExpr(Expr.Literal expr) {
        if (expr.value == null) return "nil";
        return expr.value.toString();
    }

    @Override
    public String visitGroupingExpr(Expr.Grouping expr) {
        // For RPN, just print the inside — grouping does not affect order
        return expr.expression.accept(this);
    }

    @Override
    public String visitBinaryExpr(Expr.Binary expr) {
        // Left and Right first, then the operator
        String left  = expr.left.accept(this);
        String right = expr.right.accept(this);
        return left + " " + right + " " + expr.operator.lexeme;
    }
}