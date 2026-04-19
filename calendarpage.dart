import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'toDoListPage.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Fundo azul
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: const Text('Calendário'),
        backgroundColor: const Color.fromARGB(255, 0, 140, 255),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 350,
            height: 620,
            margin: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Bem-vindo \nRicardo!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 0, 140, 255),
                  ),
                ),
                const SizedBox(height: 15),
                
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 0, 140, 255),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      children: [

                        Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TableCalendar(
                            firstDay: DateTime(2000),
                            lastDay: DateTime(2050),
                            focusedDay: _focusedDay,
                            calendarFormat: _calendarFormat,
                            
                            headerStyle: const HeaderStyle(
                              formatButtonVisible: false,
                              titleCentered: true, // Em vez de titleAlign
                              titleTextStyle: TextStyle(
                                color: Color.fromARGB(255, 0, 140, 255),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            
                            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                _selectedDay = selectedDay;
                                _focusedDay = focusedDay;
                              });
                            },
                            onFormatChanged: (format) {
                              setState(() {
                                _calendarFormat = format;
                              });
                            },
                            onPageChanged: (focusedDay) {
                              _focusedDay = focusedDay;
                            },
                            calendarStyle: CalendarStyle(
                              todayDecoration: BoxDecoration(
                                color: const Color.fromARGB(255, 0, 140, 255).withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              selectedDecoration: const BoxDecoration(
                                color: Color.fromARGB(255, 0, 140, 255),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        
                        // Botão
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                            foregroundColor: const Color.fromARGB(255, 0, 140, 255),
                            minimumSize: const Size(220, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            if (_selectedDay != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ToDoListPage(selectedDate: _selectedDay!),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "Selecionar o dia",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}