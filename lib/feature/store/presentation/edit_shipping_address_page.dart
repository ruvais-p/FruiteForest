import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';
import 'package:fruiteforest/common/widget/textfield_widget.dart';
import '../bloc/store_bloc.dart';
import '../model/shipping_address_model.dart';

class EditShippingAddressPage extends StatefulWidget {
  const EditShippingAddressPage({super.key});

  @override
  State<EditShippingAddressPage> createState() =>
      _EditShippingAddressPageState();
}

class _EditShippingAddressPageState extends State<EditShippingAddressPage> {
  final _formKey = GlobalKey<FormState>();

  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _postOfficeController = TextEditingController();
  final _postPinController = TextEditingController();

  bool _isSubmitting = false;
  bool _isLoading = true;
  ShippingAddress? _currentAddress;

  @override
  void initState() {
    super.initState();
    context.read<StoreBloc>().add(LoadShippingAddress());
  }

  @override
  void dispose() {
    _addressController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _postOfficeController.dispose();
    _postPinController.dispose();
    super.dispose();
  }

  void _populateFields(ShippingAddress address) {
    _addressController.text = address.address;
    _stateController.text = address.state;
    _districtController.text = address.district;
    _postOfficeController.text = address.postOffice;
    _postPinController.text = address.postPin;
  }

  void _submitAddress() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      context.read<StoreBloc>().add(
        UpdateShippingAddress(
          address: _addressController.text.trim(),
          state: _stateController.text.trim(),
          district: _districtController.text.trim(),
          postOffice: _postOfficeController.text.trim(),
          postPin: _postPinController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StoreBloc, StoreState>(
      listener: (context, state) {
        if (state is ShippingAddressLoaded) {
          setState(() {
            _isLoading = false;
            _currentAddress = state.address;
          });
          if (state.address != null) {
            _populateFields(state.address!);
          }
        } else if (state is ShippingAddressUpdated) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Address updated successfully! ✓'),
              backgroundColor: Colors.green,
            ),
          );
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
            'Edit Shipping Address',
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
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _currentAddress == null
            ? _buildNoAddressView()
            : _buildForm(),
      ),
    );
  }

  Widget _buildNoAddressView() {
    return Center(
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellow,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: const Text('Go Back'),
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 8),

            AppTextField(
              controller: _addressController,
              hintText: 'Address',
              maxLines: 4,
              enabled: !_isSubmitting,
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Please enter your address'
                  : null,
            ),
            const SizedBox(height: 16),

            AppTextField(
              controller: _postOfficeController,
              hintText: 'Post Office',
              enabled: !_isSubmitting,
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Please enter post office'
                  : null,
            ),
            const SizedBox(height: 16),

            AppTextField(
              controller: _districtController,
              hintText: 'District',
              enabled: !_isSubmitting,
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Please enter district'
                  : null,
            ),
            const SizedBox(height: 16),

            AppTextField(
              controller: _stateController,
              hintText: 'State',
              enabled: !_isSubmitting,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Please enter state' : null,
            ),
            const SizedBox(height: 16),

            AppTextField(
              controller: _postPinController,
              hintText: 'PIN Code',
              keyboardType: TextInputType.number,
              enabled: !_isSubmitting,
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Please enter PIN code';
                }
                if (!RegExp(r'^[0-9]{6}$').hasMatch(v.trim())) {
                  return 'PIN code must be 6 digits';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),

            SizedBox(
              height: 64,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.yellow,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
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
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
