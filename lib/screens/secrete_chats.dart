import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class SecreteChatsScreen extends StatefulWidget {
  const SecreteChatsScreen({super.key});

  @override
  State<SecreteChatsScreen> createState() => _SecreteChatsScreenState();
}

class _SecreteChatsScreenState extends State<SecreteChatsScreen> {
  final List<SecretPost> _posts = [
    SecretPost(
      username: 'Emma',
      title: 'Understanding Your Cycle',
      content:
          'Learning your body patterns helps improve your health and mood.',
      imageFile: null,
    ),
    SecretPost(
      username: 'Sophia',
      title: 'Healthy Habits',
      content: 'Sleep, hydration and nutrition affect hormonal balance.',
      imageFile: null,
    ),
    SecretPost(
      username: 'Luna',
      title: 'Mental Wellness',
      content:
          'Tracking emotions during your cycle can reveal important patterns.',
      imageFile: null,
    ),
  ];

  void _addPost(SecretPost post) {
    setState(() {
      _posts.insert(0, post);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 18),
          child: Center(
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search posts...',
              prefixIcon: const Icon(Icons.search),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.only(top: 10),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _posts.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final post = _posts[index];
          return BlogCard(
            username: post.username,
            title: post.title,
            content: post.content,
            imageFile: post.imageFile,
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: 180,
        height: 55,
        child: FloatingActionButton.extended(
          backgroundColor: Colors.pink,
          onPressed: () async {
            await Navigator.push<void>(
              context,
              MaterialPageRoute(
                builder: (context) => AddPostPage(onPostCreated: _addPost),
              ),
            );
          },
          label: const Text(
            'New Post',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          icon: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class SecretPost {
  final String username;
  final String title;
  final String content;
  final File? imageFile;

  SecretPost({
    required this.username,
    required this.title,
    required this.content,
    this.imageFile,
  });
}

class BlogCard extends StatelessWidget {
  final String username;
  final String title;
  final String content;
  final File? imageFile;

  const BlogCard({
    super.key,
    required this.username,
    required this.title,
    required this.content,
    this.imageFile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child:
                imageFile != null
                    ? Image.file(
                      imageFile!,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                    : Container(
                      height: 220,
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(Icons.image, color: Colors.grey, size: 48),
                      ),
                    ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.pink,
                      child: Icon(Icons.person, color: Colors.white, size: 18),
                    ),

                    const SizedBox(width: 10),

                    Text(
                      username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  content,
                  style: TextStyle(color: Colors.grey.shade700, height: 1.5),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Icon(Icons.favorite_border, color: Colors.grey.shade700),

                    const SizedBox(width: 20),

                    Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.grey.shade700,
                    ),

                    const SizedBox(width: 20),

                    Icon(Icons.share_outlined, color: Colors.grey.shade700),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ADD POST PAGE

class AddPostPage extends StatefulWidget {
  final void Function(SecretPost) onPostCreated;

  const AddPostPage({super.key, required this.onPostCreated});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _usernameController.dispose();
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error picking image: $e')));
      }
    }
  }

  void _submitPost() {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    final newPost = SecretPost(
      username: _usernameController.text.trim(),
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      imageFile: _selectedImage,
    );

    widget.onPostCreated(newPost);
    Navigator.pop(context, newPost);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Create Post',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Your Name',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Post Title',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: 'Content',
                  alignLabelWithHint: true,
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your post content';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _pickImage,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 40,
                            color: Colors.pink,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _selectedImage == null
                                ? 'Tap to select an image'
                                : 'Image selected ✓',
                            style: TextStyle(
                              color:
                                  _selectedImage == null
                                      ? Colors.grey
                                      : Colors.green,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (_selectedImage != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.file(
                    _selectedImage!,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              if (_selectedImage != null) const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: _submitPost,
                  child: const Text(
                    'Publish Post',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
