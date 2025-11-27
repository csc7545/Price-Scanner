import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'price_add_viewmodel.dart';

class PriceAddPage extends ConsumerStatefulWidget {
  final String productId;

  const PriceAddPage({super.key, required this.productId});

  @override
  ConsumerState<PriceAddPage> createState() => _PriceAddPageState();
}

class _PriceAddPageState extends ConsumerState<PriceAddPage> {
  final _formKey = GlobalKey<FormState>();
  final _storeController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _storeController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(priceAddViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Price')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _storeController,
                decoration: const InputDecoration(labelText: 'Store Name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              if (state.isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ref
                          .read(priceAddViewModelProvider.notifier)
                          .addPrice(
                            productId: widget.productId,
                            storeName: _storeController.text,
                            price: int.parse(_priceController.text),
                          );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Save'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
