import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';
import 'package:fruiteforest/common/widget/textfield_widget.dart';
import '../bloc/store_bloc.dart';

class AddShippingAddressPage extends StatefulWidget {
  final String itemId;

  const AddShippingAddressPage({super.key, required this.itemId});

  @override
  State<AddShippingAddressPage> createState() => _AddShippingAddressPageState();
}

class _AddShippingAddressPageState extends State<AddShippingAddressPage> {
  final _formKey = GlobalKey<FormState>();

  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _postOfficeController = TextEditingController();
  final _postPinController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _addressController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _postOfficeController.dispose();
    _postPinController.dispose();
    super.dispose();
  }

  void _submitAddress() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      context.read<StoreBloc>().add(
        AddShippingAddress(
          address: _addressController.text.trim(),
          state: _stateController.text.trim(),
          district: _districtController.text.trim(),
          postOffice: _postOfficeController.text.trim(),
          postPin: _postPinController.text.trim(),
          itemId: widget.itemId,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StoreBloc, StoreState>(
      listener: (context, state) {
        if (state is ShippingAddressAdded || state is OrderPlaced) {
          Navigator.pop(context);
        } else if (state is StorePurchaseFailed) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "Add Shipping Address",
            style: Theme.of(context).textTheme.displayMedium,
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),

                /// Address (multiline)
                AppTextField(
                  controller: _addressController,
                  hintText: 'Address',
                  maxLines: 4,
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                /// Post Office
                AppTextField(
                  controller: _postOfficeController,
                  hintText: 'Post Office',
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter post office';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                /// District
                AppTextField(
                  controller: _districtController,
                  hintText: 'District',
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter district';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                /// State
                AppTextField(
                  controller: _stateController,
                  hintText: 'State',
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter state';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                /// PIN Code
                AppTextField(
                  controller: _postPinController,
                  hintText: 'PIN Code',
                  keyboardType: TextInputType.number,
                  enabled: !_isSubmitting,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter PIN code';
                    }
                    if (!RegExp(r'^[0-9]{6}$').hasMatch(value.trim())) {
                      return 'PIN code must be 6 digits';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                /// DONE button
                SizedBox(
                  height: 64,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitAddress,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellow,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 0,
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'DONE',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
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
