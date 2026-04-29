<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>JSP - Hello World</title>
</head>
<body>
<h1>Задание 1</h1>
<h2>Создайте веб-приложение, отображающее текущее время и дату.</h2>
<h3>Текущее время и дата:</h3>
<h3><%= new java.util.Date() %></h3>
<br/>
<h1>Задание 2</h1>
<h2>Создайте веб-приложение, которое по нажатию на кнопку запускает таймер обратного отсчёта.</h2>
<h2>Величина времени для отсчета вводится в текстовое поле.</h2>
<h3>Таймер обратного отсчёта</h3>

<label for="seconds">Время в секундах:</label>
<input type="number" id="seconds" min="0" step="1" value="10">
<button id="startBtn">Запустить</button>

<div class="timer" id="timerDisplay">0</div>
<div id="message" class="message"></div>

<script>
  let intervalId = null;          // идентификатор интервала
  let currentTime = 0;            // текущее оставшееся время

  const startBtn = document.getElementById('startBtn');
  const secondsInput = document.getElementById('seconds');
  const timerDisplay = document.getElementById('timerDisplay');
  const messageDiv = document.getElementById('message');

  // Функция обновления отображения таймера
  function updateDisplay() {
    timerDisplay.textContent = currentTime;
    if (currentTime <= 0) {
      stopTimer();
      messageDiv.textContent = "Время вышло!";
    }
  }

  // Остановка таймера и очистка интервала
  function stopTimer() {
    if (intervalId !== null) {
      clearInterval(intervalId);
      intervalId = null;
    }
  }

  // Запуск таймера с заданным начальным значением
  function startTimer(initialSeconds) {
    // Останавливаем предыдущий таймер, если он был
    stopTimer();
    // Сбрасываем сообщение
    messageDiv.textContent = "";
    // Устанавливаем начальное значение и отображаем
    currentTime = initialSeconds;
    updateDisplay();

    // Если время уже 0 или отрицательное – ничего не запускаем
    if (currentTime <= 0) {
      messageDiv.textContent = "Введите положительное число секунд.";
      return;
    }

    // Запускаем новый интервал
    intervalId = setInterval(() => {
      if (currentTime > 0) {
        currentTime--;
        updateDisplay();
      } else {
        // Автоматически остановится в updateDisplay()
      }
    }, 1000);
  }

  // Обработчик нажатия кнопки
  startBtn.addEventListener('click', () => {
    // Получаем значение из поля ввода и преобразуем в целое число
    let seconds = parseInt(secondsInput.value, 10);
    // Проверка на корректность
    if (isNaN(seconds) || seconds < 0) {
      messageDiv.textContent = "Пожалуйста, введите неотрицательное целое число секунд.";
      return;
    }
    startTimer(seconds);
  });
</script>
<br/>
<h1>Задание 3</h1>
<h2>Создайте веб-приложение, отображающее произвольную цитату.</h2>
<h2>Каждый раз, когда пользователь обновляет страницу, на экране появляется новая цитата.</h2>
<div class="quote-container">
  <%
    String[][] quotes = {
            {"Будьте изменением, которое вы хотите видеть в мире.", "Махатма Ганди"},
            {"Жизнь - это то, что с тобой происходит, пока ты строишь планы.", "Джон Леннон"},
            {"Не важно, как медленно ты идешь, главное - не останавливаться.", "Конфуций"},
            {"Сложнее всего начать действовать, остальное зависит только от упорства.", "Амелия Эрхарт"},
            {"Наши сомнения - это предатели, которые лишают нас того хорошего, что мы могли бы получить.", "Уильям Шекспир"},
            {"Единственный способ делать великую работу - любить то, что ты делаешь.", "Стив Джобс"},
            {"Если ты можешь мечтать, ты можешь и осуществить свои мечты.", "Уолт Дисней"},
            {"Успех - это способность идти от неудачи к неудаче, не теряя энтузиазма.", "Уинстон Черчилль"},
            {"Тот, кто не может изменить само течение мысли, не может изменить и своих действий.", "Герберт Уэллс"},
            {"Не ждите. Время никогда не будет идеальным.", "Наполеон Хилл"}
    };

    // Случайный выбор (при каждом запросе)
    int index = (int)(Math.random() * quotes.length);
    String quote = quotes[index][0];
    String author = quotes[index][1];
  %>

  <div class="quote-text">“<%= quote %>”</div>
  <div class="quote-author">— <%= author %></div>

  <div class="refresh-hint">
    Обновите страницу (F5), чтобы увидеть новую цитату
  </div>
  <button onclick="location.reload();">Показать другую цитату</button>
</div>

</body>
</html>