import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:projetecotras/database/db.dart';

class AddCar extends StatefulWidget {
  // final int usreId;
  const AddCar({
    super.key,
    // , required this.usreId
  });

  @override
  State<AddCar> createState() => _AddCarState();
}

GlobalKey formstate = GlobalKey();

class _AddCarState extends State<AddCar> {
  final TextEditingController ownerIdController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController modeController = TextEditingController();
  final TextEditingController fueltypeController = TextEditingController();
  final TextEditingController mileageController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final List<File> _photos = [];
  final ImagePicker _picker = ImagePicker();
  bool _isPickingImage = false;
  Future<void> _pickImage() async {
    if (_isPickingImage) return;
    setState(() {
      _isPickingImage = true;
    });
    try {
      // print("Début de _pickImage");
      final PickedFile = await _picker.pickImage(source: ImageSource.gallery);
      // print("Image sélectionnée : $PickedFile");
      if (PickedFile != null) {
        setState(() {
          _photos.add(File(PickedFile.path));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur lors de la sélection de la photo : $e")),
      );
    } finally {
      setState(() {
        _isPickingImage = false;
      });
    }
  }

  void _removePhoto(int index) {
    setState(() {
      _photos.removeAt(index);
    });
  }

  _addCar() {
    String ownerId = ownerIdController.text;
    String brand = brandController.text;
    String model = modeController.text;
    String fueltype = fueltypeController.text;
    String mileage = mileageController.text;
    String price = priceController.text;
    String status = statusController.text;
    if (ownerId.isEmpty ||
        brand.isEmpty ||
        model.isEmpty ||
        fueltype.isEmpty ||
        mileage.isEmpty ||
        price.isEmpty ||
        status.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Veuillez remplir tous les champs obligatoires",
            style: TextStyle(color: Colors.red),
          ),
        ),
      );
      return;
    } else {
      DbEcotras.addCar(
        ownerId: ownerId,
        brand: brand,
        model: model,
        fueltype: fueltype,
        mileage: mileage,
        price: price,
        status: status,
        photos: _photos.map((file) => file.path).toList(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Voiture ajoutée avec succès !",
            style: TextStyle(color: Colors.green),
          ),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    brandController.dispose();
    modeController.dispose();
    fueltypeController.dispose();
    mileageController.dispose();
    priceController.dispose();
    statusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          margin: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [_header(context), _inputFields(context)],
            ),
          ),
        ),
      ),
    );
  }

  _header(context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Icon(Icons.output_rounded),
        ),
        Text(
          "Add a Car",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        Text("Enter details to add your car"),
      ],
    );
  }

  _inputFields(context) {
    return Form(
      autovalidateMode: AutovalidateMode.always,
      key: formstate,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [
          TextFormField(
            controller: ownerIdController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("owner ID"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: brandController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("Brand"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            maxLength: 8,
            controller: modeController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("Model"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: fueltypeController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("fuelType"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: mileageController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("mileage"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          TextFormField(
            controller: priceController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("price"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: statusController,
            validator: (value) {
              if (value!.isEmpty) {
                return "champs vide";
              }
            },
            decoration: InputDecoration(
              label: Text("Status"),
              fillColor: Theme.of(context).primaryColor.withOpacity(0.1),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 10),
          const Text("Car Photo", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          _photos.isEmpty
              ? const Text("Any Photo added")
              : Wrap(
                spacing: 10,
                runSpacing: 10,
                children:
                    _photos.asMap().entries.map((entry) {
                      int index = entry.key;
                      File photo = entry.value;
                      return Stack(
                        children: [
                          Image.file(
                            photo,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: IconButton(
                              onPressed: () => _removePhoto(index),
                              icon: const Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
              ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _isPickingImage ? null : _pickImage,
            child: const Text("Add Photo"),
            style: ButtonStyle(),
          ),

          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: ElevatedButton(
              onPressed: _addCar,
              child: Text(
                "Add Car",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff35573b),
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
