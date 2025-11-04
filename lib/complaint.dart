import 'package:eyes/api/loginapi.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ComplaintUser extends StatefulWidget {
  const ComplaintUser({super.key});

  @override
  _ComplaintUserState createState() => _ComplaintUserState();
}

class _ComplaintUserState extends State<ComplaintUser> {
  final TextEditingController enterComplaint = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final Dio dio = Dio();

  List<Map<String, dynamic>> _complaints = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchComplaints();
  }

  Future<void> _submitFeedback() async {
    if (enterComplaint.text.trim().isEmpty) return;

    setState(() => _isLoading = true);
    try {
      final response = await dio.post(
        '$baseUrl/Complaint/$loginid',
        data: {'Complaint_text': enterComplaint.text},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Complaint submitted successfully!')),
        );
        enterComplaint.clear();
        FocusScope.of(context).unfocus();
        await _fetchComplaints();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error submitting complaint: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchComplaints() async {
    setState(() => _isLoading = true);
    try {
      final response = await dio.get('$baseUrl/Complaint/$loginid');
      print(response.data);
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          setState(() {
            _complaints = List<Map<String, dynamic>>.from(data.reversed);
          });
        } else {
          setState(() {
            _complaints = [];
          });
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching complaints: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void didChangeDependencies() {
    // 🟢 Ensure it reloads each time you open the Complaint tab
    super.didChangeDependencies();
    _fetchComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: enterComplaint,
                    style: const TextStyle(color: Colors.white),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Please enter your complaint' : null,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Enter complaint',
                      labelStyle: TextStyle(color: Colors.white),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding:
                          const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    ),
                    onPressed: _isLoading
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              _submitFeedback();
                            }
                          },
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Submit',
                            style: TextStyle(
                              color: Colors.amberAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(color: Colors.white70),
            const SizedBox(height: 10),

            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.amberAccent),
                    )
                  : _complaints.isEmpty
                      ? const Center(
                          child: Text(
                            'No complaints found.',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _fetchComplaints,
                          color: Colors.amberAccent,
                          child: ListView.builder(
                            itemCount: _complaints.length,
                            itemBuilder: (context, index) {
                              final complaint = _complaints[index];
                              final complaintText =
                                  complaint['Complaint_text'] ?? '(No complaint text)';
                              final replyText =
                                  complaint['reply'] ?? 'No reply yet.';

                              return Card(
                                color: Colors.grey[900],
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: ListTile(
                                  title: Text(
                                    'Complaint: $complaintText',
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  ),
                                  subtitle: Padding(
                                    padding:
                                        const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      'Reply: $replyText',
                                      style: TextStyle(
                                        color: replyText == 'No reply yet.'
                                            ? Colors.grey
                                            : Colors.greenAccent,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    enterComplaint.dispose();
    super.dispose();
  }
}
