
double square(double n)
{
    return (n * n);
}

double sum_of_squares(double x, double y)
{
    return square(x) + square(y);
}

double fn(double x, double y, double z)
{
    if (x > y && y > z)
        return sum_of_squares(x, y);
    if (x > y && z > y)
        return sum_of_squares(x, z);
    return sum_of_squares(y, z);
}

int main(void)
{
    square(3);
    return 0;
}
