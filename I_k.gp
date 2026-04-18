# Настройки вывода
set terminal qt enhanced font "Arial,12" size 800,600
# Для сохранения в файл (раскомментировать при необходимости):
set terminal pngcairo enhanced font "Arial,12" size 800,600
set output "Ik.png"

# Русские подписи (если терминал поддерживает UTF-8)
set encoding utf8

# Заголовок графика
set title "Зависимость I_к от U_{эб}" font "Arial,14"

# Подписи осей
set xlabel "U_{эб}, В"
set ylabel "I_к, мА"

# Включаем сетку и разметку
set grid
set tics out

# Убираем легенду
unset key

# Устанавливаем диапазоны осей
set xrange [0:0.50]
set yrange [0:0.025]

# Настройка положения графика на картинке
set lmargin at screen 0.12
set rmargin at screen 0.95
set bmargin at screen 0.10
set tmargin at screen 0.95

# Добавляем оси, проходящие через (0;0)
set xzeroaxis lt -1 lw 1 lc "black"
set yzeroaxis lt -1 lw 1 lc "black"

# Данные (I_k в мА, как в таблице)
$DATA << EOD
0.30   0.0002
0.31   0.0003
0.32   0.0006
0.33   0.0010
0.34   0.0016
0.35   0.0024
0.36   0.0033
0.37   0.0047
0.38   0.0063
0.39   0.0075
0.40   0.0100
0.41   0.0123
0.42   0.0155
0.43   0.0172
0.44   0.0192
0.45   0.0219
EOD

# Параметры из предыдущей аппроксимации (ln I_k = A + B*U_эб)
# A = ln I_0 = -16.72366, B = e/(kT) = 30.5189
# I_0 = exp(A) = 5.4e-8 мА = 5.4e-11 А (но оставим в мА)
I0 = 5.4e-8
B = 30.5189

# Экспоненциальная функция: I_k = I_0 * exp(B * U_эб)
f(x) = I0 * exp(B * x)

# Построение графика
plot $DATA using 1:2 with points pt 7 ps 1.5 lc "red", \
     f(x) with lines lw 2 lc "blue"

# Вывод информации в консоль
print sprintf("\n=== Экспоненциальная аппроксимация ===")
print sprintf("I_0 = %.2e мА", I0)
print sprintf("e/(kT) = %.4f", B)
print sprintf("Функция: I_k = %.2e * exp(%.4f * U_эб)", I0, B)

pause -1 "Нажмите Enter для выхода"