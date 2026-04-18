# Настройки вывода
set terminal qt enhanced font "Arial,12" size 800,600
# Для сохранения в файл (раскомментировать при необходимости):
set terminal pngcairo enhanced font "Arial,12" size 800,600
set output "lnIk_vs_Ueb.png"

# Русские подписи (если терминал поддерживает UTF-8)
set encoding utf8

# Заголовок графика
set title "Зависимость ln(I_к) от U_{эб}" font "Arial,14"

# Подписи осей
set xlabel "U_{эб}, В"
set ylabel "ln(I_к)"

# Включаем сетку и разметку
set grid
set tics out

# Убираем легенду
unset key

# Устанавливаем диапазоны осей, чтобы включить точку (0;0)
set xrange [0:0.50]
set yrange [-9:0]

# Настройка положения графика на картинке (отступы от краёв)
set lmargin at screen 0.12
set rmargin at screen 0.95
set bmargin at screen 0.10
set tmargin at screen 0.95

# Добавляем оси, проходящие через (0;0)
set xzeroaxis lt -1 lw 1 lc "black"
set yzeroaxis lt -1 lw 1 lc "black"

# Данные (встроенные)
$DATA << EOD
0.30   -8.5172
0.31   -8.1117
0.32   -7.4186
0.33   -6.9078
0.34   -6.4378
0.35   -6.0323
0.36   -5.7138
0.37   -5.3602
0.38   -5.0672
0.39   -4.8929
0.40   -4.6052
0.41   -4.3982
0.42   -4.1669
0.43   -4.0628
0.44   -3.9528
0.45   -3.8213
EOD

# Аппроксимация прямой: f(x) = A + B*x
f(x) = A + B*x

# Подгонка методом наименьших квадратов
fit f(x) $DATA using 1:2 via A, B

# Построение графика
plot $DATA using 1:2 with points pt 7 ps 1.5 lc "red", \
     f(x) with lines lw 2 lc "blue"

# Вывод результатов в консоль
print sprintf("\n=== Результаты аппроксимации ===")
print sprintf("ln(I_0) = %.4f", A)
print sprintf("e/(kT) = %.4f", B)
print sprintf("I_0 = %.4e мА", exp(A))
print sprintf("\nУравнение прямой: ln(I_k) = %.4f + %.4f * U_эб", A, B)

pause -1 "Нажмите Enter для выхода"