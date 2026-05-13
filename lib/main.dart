import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Task {
  String title;
  String description;
  String priority;
  DateTime deadline;
  bool isDone;

  Task({
    required this.title,
    required this.description,
    required this.priority,
    required this.deadline,
    this.isDone = false,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder Tugas',
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Task> tasks = [];

  String selectedFilter = "Semua";

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void deleteTask(Task task) {
    setState(() {
      tasks.remove(task);
    });
  }

  List<Task> get filteredTasks {

    if (selectedFilter == "Belum Selesai") {
      return tasks.where((task) => !task.isDone).toList();
    }

    if (selectedFilter == "Selesai") {
      return tasks.where((task) => task.isDone).toList();
    }

    return tasks;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: const Icon(
          Icons.menu,
          color: Colors.black,
        ),

        centerTitle: true,

        title: const Text(
          "Reminder Tugas",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.search,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            const Text(
              "Halo, Mahasiswa!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Jangan lupa selesaikan tugas hari ini 💪",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [
                filterButton("Semua"),
                filterButton("Belum Selesai"),
                filterButton("Selesai"),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: filteredTasks.isEmpty

                  ? const Center(
                      child: Text(
                        "Belum ada tugas",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                        ),
                      ),
                    )

                  : ListView.builder(
                      itemCount: filteredTasks.length,

                      itemBuilder: (context, index) {

                        final task = filteredTasks[index];

                        return GestureDetector(

                          onTap: () async {

                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                  task: task,
                                  onDelete: () {
                                    deleteTask(task);
                                  },
                                ),
                              ),
                            );

                            setState(() {});
                          },

                          child: Container(
                            margin:
                                const EdgeInsets.only(
                              bottom: 16,
                            ),

                            padding:
                                const EdgeInsets.all(16),

                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black26,
                              ),

                              borderRadius:
                                  BorderRadius.circular(
                                16,
                              ),
                            ),

                            child: Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                GestureDetector(

                                  onTap: () {

                                    setState(() {
                                      task.isDone =
                                          !task.isDone;
                                    });
                                  },

                                  child: Icon(
                                    task.isDone
                                        ? Icons
                                            .check_circle_outline
                                        : Icons
                                            .radio_button_unchecked,
                                    size: 30,
                                  ),
                                ),

                                const SizedBox(width: 14),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        task.title,
                                        style:
                                            const TextStyle(
                                          fontSize: 18,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),

                                      const SizedBox(
                                          height: 6),

                                      Text(
                                        task.description,
                                        style:
                                            const TextStyle(
                                          fontSize: 14,
                                          color: Colors
                                              .black54,
                                        ),
                                      ),

                                      const SizedBox(
                                          height: 12),

                                      Row(
                                        children: [

                                          const Icon(
                                            Icons
                                                .calendar_today_outlined,
                                            size: 18,
                                            color: Colors
                                                .black54,
                                          ),

                                          const SizedBox(
                                              width: 6),

                                          Text(
                                            "${task.deadline.day}/${task.deadline.month}/${task.deadline.year}",
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.chevron_right,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey.shade300,
        elevation: 3,

        child: const Icon(
          Icons.add,
          color: Colors.black,
          size: 35,
        ),

        onPressed: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddTaskScreen(),
            ),
          );

          if (result != null && result is Task) {

            addTask(result);
          }
        },
      ),
    );
  }

  Widget filterButton(String text) {

    bool isSelected = selectedFilter == text;

    return GestureDetector(

      onTap: () {

        setState(() {
          selectedFilter = text;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),

        decoration: BoxDecoration(

          color: isSelected
              ? Colors.black
              : Colors.white,

          border: Border.all(
            color: Colors.black26,
          ),

          borderRadius:
              BorderRadius.circular(12),
        ),

        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w500,

            color: isSelected
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }
}

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();
}

class _AddTaskScreenState
    extends State<AddTaskScreen> {

  final titleController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  String priority = "Sedang";

  DateTime selectedDate = DateTime.now();

  Future<void> pickDate() async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {

      setState(() {
        selectedDate = picked;
      });
    }
  }

  void saveTask() {

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Semua field harus diisi"),
        ),
      );

      return;
    }

    Task newTask = Task(
      title: titleController.text,
      description: descriptionController.text,
      priority: priority,
      deadline: selectedDate,
    );

    Navigator.pop(context, newTask);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "Tambah Tugas",
          style: TextStyle(
            color: Colors.black,
          ),
        ),

        iconTheme:
            const IconThemeData(
          color: Colors.black,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: titleController,

              decoration: InputDecoration(
                labelText: "Judul Tugas",

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
                  descriptionController,

              maxLines: 4,

              decoration: InputDecoration(
                labelText: "Deskripsi",

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField(
              value: priority,

              items: const [

                DropdownMenuItem(
                  value: "Rendah",
                  child: Text("Rendah"),
                ),

                DropdownMenuItem(
                  value: "Sedang",
                  child: Text("Sedang"),
                ),

                DropdownMenuItem(
                  value: "Tinggi",
                  child: Text("Tinggi"),
                ),
              ],

              onChanged: (value) {

                setState(() {
                  priority = value!;
                });
              },

              decoration: InputDecoration(
                labelText: "Prioritas",

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),

              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black26,
                ),

                borderRadius:
                    BorderRadius.circular(12),
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  Text(
                    "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  ),

                  IconButton(
                    onPressed: pickDate,

                    icon: const Icon(
                      Icons.calendar_month,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.black,

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),
                  ),
                ),

                onPressed: saveTask,

                child: const Text(
                  "Simpan Tugas",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatefulWidget {

  final Task task;
  final VoidCallback onDelete;

  const DetailScreen({
    super.key,
    required this.task,
    required this.onDelete,
  });

  @override
  State<DetailScreen> createState() =>
      _DetailScreenState();
}

class _DetailScreenState
    extends State<DetailScreen> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),

        centerTitle: true,

        title: const Text(
          "Detail Tugas",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(
              Icons.more_vert,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black26,
                ),

                borderRadius:
                    BorderRadius.circular(14),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Container(
                        width: 56,
                        height: 56,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.black26,
                          ),
                        ),

                        child: const Icon(
                          Icons.description_outlined,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              widget.task.title,

                              style:
                                  const TextStyle(
                                fontSize: 22,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),

                              decoration:
                                  BoxDecoration(
                                border: Border.all(
                                  color:
                                      Colors.black45,
                                ),

                                borderRadius:
                                    BorderRadius.circular(
                                  30,
                                ),
                              ),

                              child: Text(
                                widget.task.isDone
                                    ? "Selesai"
                                    : "Belum Selesai",

                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  detailItem(
                    Icons.calendar_today_outlined,
                    "Deadline",
                    "${widget.task.deadline.day}/${widget.task.deadline.month}/${widget.task.deadline.year}",
                  ),

                  const SizedBox(height: 22),

                  detailItem(
                    Icons.sell_outlined,
                    "Prioritas",
                    widget.task.priority,
                  ),

                  const SizedBox(height: 22),

                  detailItem(
                    Icons.description_outlined,
                    "Deskripsi",
                    widget.task.description,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black26,
                ),

                borderRadius:
                    BorderRadius.circular(14),
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Status",
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        widget.task.isDone
                            ? "Selesai"
                            : "Belum Selesai",

                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Switch(
                    value: widget.task.isDone,

                    onChanged: (value) {

                      setState(() {
                        widget.task.isDone =
                            value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const Spacer(),

            Row(
              children: [

                Expanded(
                  child: SizedBox(
                    height: 55,

                    child: OutlinedButton.icon(

                      style:
                          OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.black26,
                        ),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            12,
                          ),
                        ),
                      ),

                      onPressed: () {

                        widget.onDelete();

                        Navigator.pop(context);
                      },

                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.black,
                      ),

                      label: const Text(
                        "Hapus Tugas",

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: SizedBox(
                    height: 55,

                    child: ElevatedButton.icon(

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.grey.shade200,

                        elevation: 0,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            12,
                          ),
                        ),
                      ),

                      onPressed: () async {

                        final result =
                            await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                EditTaskScreen(
                              task: widget.task,
                            ),
                          ),
                        );

                        if (result != null) {
                          setState(() {});
                        }
                      },

                      icon: const Icon(
                        Icons.edit_outlined,
                        color: Colors.black,
                      ),

                      label: const Text(
                        "Edit Tugas",

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem(
    IconData icon,
    String title,
    String value,
  ) {

    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Icon(
          icon,
          size: 24,
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                value,

                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class EditTaskScreen extends StatefulWidget {

  final Task task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });

  @override
  State<EditTaskScreen> createState() =>
      _EditTaskScreenState();
}

class _EditTaskScreenState
    extends State<EditTaskScreen> {

  late TextEditingController
      titleController;

  late TextEditingController
      descriptionController;

  late String priority;

  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(
      text: widget.task.title,
    );

    descriptionController =
        TextEditingController(
      text: widget.task.description,
    );

    priority = widget.task.priority;

    selectedDate =
        widget.task.deadline;
  }

  Future<void> pickDate() async {

    DateTime? picked =
        await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {

      setState(() {
        selectedDate = picked;
      });
    }
  }

  void updateTask() {

    widget.task.title =
        titleController.text;

    widget.task.description =
        descriptionController.text;

    widget.task.priority =
        priority;

    widget.task.deadline =
        selectedDate;

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "Edit Tugas",

          style: TextStyle(
            color: Colors.black,
          ),
        ),

        iconTheme:
            const IconThemeData(
          color: Colors.black,
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller:
                  titleController,

              decoration:
                  InputDecoration(
                labelText:
                    "Judul Tugas",

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
                  descriptionController,

              maxLines: 4,

              decoration:
                  InputDecoration(
                labelText:
                    "Deskripsi",

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField(
              value: priority,

              items: const [

                DropdownMenuItem(
                  value: "Rendah",
                  child:
                      Text("Rendah"),
                ),

                DropdownMenuItem(
                  value: "Sedang",
                  child:
                      Text("Sedang"),
                ),

                DropdownMenuItem(
                  value: "Tinggi",
                  child:
                      Text("Tinggi"),
                ),
              ],

              onChanged: (value) {

                setState(() {
                  priority = value!;
                });
              },

              decoration:
                  InputDecoration(
                labelText:
                    "Prioritas",

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),

              decoration:
                  BoxDecoration(
                border: Border.all(
                  color:
                      Colors.black26,
                ),

                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  Text(
                    "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  ),

                  IconButton(
                    onPressed:
                        pickDate,

                    icon:
                        const Icon(
                      Icons
                          .calendar_month,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,

              child:
                  ElevatedButton(

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.black,

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),
                  ),
                ),

                onPressed:
                    updateTask,

                child:
                    const Text(
                  "Update Tugas",

                  style: TextStyle(
                    color:
                        Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}