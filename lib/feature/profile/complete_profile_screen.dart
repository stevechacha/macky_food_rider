import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';

enum ProfileStep {
  personalInfo,
  emergencyContact,
  baseAddress,
  proofOfAddress,
  bankInfo,
  faceVerification,
  identityVerification,
}

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  ProfileStep currentStep = ProfileStep.personalInfo;
  final PageController _pageController = PageController();

  // Form data
  final Map<String, dynamic> _formData = {
    'firstName': '',
    'lastName': '',
    'phoneNumber': '+2348133887495',
    'email': '',
    'profileImage': null,
    'deliveryBag': false,
    'rideType': '',
    'experience': '',
    'emergencyFirstName': '',
    'emergencyLastName': '',
    'emergencyPhone': '',
    'emergencyRelationship': '',
    'baseAddress': '',
    'proofOfAddressType': '',
    'proofOfAddressFile': null,
    'accountNumber': '',
    'bankName': '',
    'faceImage': null,
    'identityCountry': '',
    'identityDocumentType': '',
    'identityFile': null,
  };

  // Country code data
  String _selectedCountryCode = '+234';
  String _selectedCountryFlag = '🇳🇬';
  String _selectedCountryName = 'Nigeria';

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Complete profile',
      showAppBar: true,
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildPersonalInfoStep(),
                _buildEmergencyContactStep(),
                _buildBaseAddressStep(),
                _buildProofOfAddressStep(),
                _buildBankInfoStep(),
                _buildFaceVerificationStep(),
                _buildIdentityVerificationStep(),
              ],
            ),
          ),
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    final totalSteps = ProfileStep.values.length;
    final currentStepIndex = ProfileStep.values.indexOf(currentStep);

    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        children: [
          Row(
            children: List.generate(totalSteps, (index) {
              final isCompleted = index <= currentStepIndex;
              
              return Expanded(
                child: Container(
                  height: 3,
                  margin: EdgeInsets.only(
                    right: index < totalSteps - 1 ? AppTheme.spacing4 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: isCompleted ? AppTheme.primaryGreen : AppTheme.divider,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal information',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Enter your personal information below',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing32),
          _buildAvatarSection(),
          const SizedBox(height: AppTheme.spacing32),
          Row(
            children: [
              Expanded(
                child: _buildInputField('First name', 'firstName', 'Enter your first name'),
              ),
              const SizedBox(width: AppTheme.spacing12),
              Expanded(
                child: _buildInputField('Last name', 'lastName', 'Enter your last name'),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacing20),
          _buildPhoneNumberField(),
          const SizedBox(height: AppTheme.spacing20),
          _buildInputField('Email address', 'email', 'Enter your email address'),
          const SizedBox(height: AppTheme.spacing32),
          _buildDeliveryBagSection(),
          const SizedBox(height: AppTheme.spacing32),
          _buildRideTypeSection(),
          const SizedBox(height: AppTheme.spacing32),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Year(s) of Experience',
                style: AppTheme.body2.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppTheme.spacing8),
              TextFormField(
                initialValue: _formData['experience'],
                decoration: InputDecoration(
                  hintText: 'Share your year(s) of experience',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius8),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _formData['experience'] = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContactStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Emergency contact',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Enter your emergency contact below',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildInputField('First name', 'emergencyFirstName', 'Enter first name'),
          const SizedBox(height: AppTheme.spacing16),
          _buildInputField('Last name', 'emergencyLastName', 'Enter last name'),
          const SizedBox(height: AppTheme.spacing16),
          _buildInputField('Phone number', 'emergencyPhone', 'Enter phone number'),
          const SizedBox(height: AppTheme.spacing24),
          _buildRelationshipSection(),
        ],
      ),
    );
  }

  Widget _buildBaseAddressStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Base address',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Enter your base address',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildAddressSearchField(),
          const SizedBox(height: AppTheme.spacing16),
          _buildSuggestedAddresses(),
        ],
      ),
    );
  }

  Widget _buildProofOfAddressStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Proof of address',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'For safety and credibility, please upload a proof of address document',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildAddressDisplay(),
          const SizedBox(height: AppTheme.spacing24),
          _buildDocumentTypeSection(),
          const SizedBox(height: AppTheme.spacing24),
          _buildFileUploadSection('proofOfAddressFile', 'Upload document'),
        ],
      ),
    );
  }

  Widget _buildBankInfoStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bank info',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Enter your bank information below',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildInputField('Account number', 'accountNumber', 'Enter account number'),
          const SizedBox(height: AppTheme.spacing16),
          _buildBankDropdown(),
          const SizedBox(height: AppTheme.spacing16),
          if (_formData['accountNumber'].isNotEmpty && _formData['bankName'].isNotEmpty)
            _buildAccountVerification(),
        ],
      ),
    );
  }

  Widget _buildFaceVerificationStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Face verification',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Help us ensure quality and food safety delivery for every customer',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildFaceUploadSection(),
        ],
      ),
    );
  }

  Widget _buildIdentityVerificationStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Identity verification',
            style: AppTheme.headline3,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'For safety and credibility, please upload a valid ID',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: AppTheme.spacing24),
          _buildCountryDropdown(),
          const SizedBox(height: AppTheme.spacing16),
          _buildIdentityDocumentTypeSection(),
          const SizedBox(height: AppTheme.spacing24),
          _buildFileUploadSection('identityFile', 'Upload document'),
        ],
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: _formData['profileImage'] != null 
                    ? Colors.transparent 
                    : AppTheme.primaryGreen,
                child: _formData['profileImage'] != null && _formData['profileImage'] != 'profile_image'
                    ? ClipOval(
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: FileImage(File(_formData['profileImage'])),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      )
                    : Text(
                        'JA',
                        style: AppTheme.headline2.copyWith(
                          color: AppTheme.surface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.surface,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: AppTheme.surface,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacing8),
          TextButton(
            onPressed: () {
              _showImagePickerDialog();
            },
            child: Text(
              'Change photo',
              style: AppTheme.body2.copyWith(
                color: AppTheme.primaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String key, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        TextFormField(
          initialValue: _formData[key],
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radius8),
            ),
          ),
          onChanged: (value) {
            setState(() {
              _formData[key] = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildPhoneNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone number',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                _showCountryCodeDialog();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing12,
                  vertical: AppTheme.spacing12,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen,
                  borderRadius: BorderRadius.circular(AppTheme.radius8),
                ),
                              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selectedCountryFlag,
                    style: AppTheme.body2,
                  ),
                  const SizedBox(width: AppTheme.spacing4),
                  Text(
                    _selectedCountryCode,
                    style: AppTheme.body2.copyWith(
                      color: AppTheme.surface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacing4),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppTheme.surface,
                    size: 16,
                  ),
                ],
              ),
              ),
            ),
            const SizedBox(width: AppTheme.spacing8),
            Expanded(
              child: TextFormField(
                initialValue: _formData['phoneNumber'].replaceAll(_selectedCountryCode, ''),
                decoration: InputDecoration(
                  hintText: '8133887495',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius8),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _formData['phoneNumber'] = '$_selectedCountryCode$value';
                  });
                },
              ),
            ),
            const SizedBox(width: AppTheme.spacing8),
            TextButton(
              onPressed: () {
                // Handle edit phone number
              },
              child: Text(
                'Edit',
                style: AppTheme.body2.copyWith(
                  color: AppTheme.primaryGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDeliveryBagSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Delivery Bag & Helmet',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing16),
        Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: _formData['deliveryBag'],
              onChanged: (value) {
                setState(() {
                  _formData['deliveryBag'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            const Text('Yes, I\'m interested'),
          ],
        ),
        Row(
          children: [
            Radio<bool>(
              value: false,
              groupValue: _formData['deliveryBag'],
              onChanged: (value) {
                setState(() {
                  _formData['deliveryBag'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            const Text('No, I\'m not interested'),
          ],
        ),
        if (_formData['deliveryBag'] == true)
          Padding(
            padding: const EdgeInsets.only(top: AppTheme.spacing16),
            child: Text(
              'By clicking "Yes, I\'m interested" you agree to Macky\'s Food Terms of usage for delivery bag & helmet',
              style: AppTheme.caption.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildRideTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ride Type',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing16),
        Row(
          children: [
            Radio<String>(
              value: 'Bicycle',
              groupValue: _formData['rideType'],
              onChanged: (value) {
                setState(() {
                  _formData['rideType'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            const Text('Bicycle'),
          ],
        ),
        Row(
          children: [
            Radio<String>(
              value: 'Bike',
              groupValue: _formData['rideType'],
              onChanged: (value) {
                setState(() {
                  _formData['rideType'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            const Text('Bike'),
          ],
        ),
      ],
    );
  }

  Widget _buildRelationshipSection() {
    final relationships = ['Father', 'Mother', 'Siblings', 'Friend', 'Spouse'];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tell us about your relationship',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        ...relationships.map((relationship) => Row(
          children: [
            Radio<String>(
              value: relationship,
              groupValue: _formData['emergencyRelationship'],
              onChanged: (value) {
                setState(() {
                  _formData['emergencyRelationship'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            Text(relationship),
          ],
        )),
      ],
    );
  }

  Widget _buildAddressSearchField() {
    return TextFormField(
      decoration: InputDecoration(
        hintText: 'Enter address',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTheme.radius8),
        ),
      ),
      onChanged: (value) {
        setState(() {
          _formData['baseAddress'] = value;
        });
      },
    );
  }

  Widget _buildSuggestedAddresses() {
    final addresses = [
      'Suruka, P.O.W Mafemi Crescent, Abuja, Nigeria',
      'Suruka 21, 212 P.O.W Mafemi along Crescent, Abuja, Nigeria',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Suggested addresses',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        ...addresses.map((address) => Container(
          margin: const EdgeInsets.only(bottom: AppTheme.spacing8),
          padding: const EdgeInsets.all(AppTheme.spacing12),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.border),
            borderRadius: BorderRadius.circular(AppTheme.radius8),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.location_on,
                color: AppTheme.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: AppTheme.spacing8),
              Expanded(
                child: Text(
                  address,
                  style: AppTheme.body2,
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildAddressDisplay() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing12),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(AppTheme.radius8),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.location_on,
            color: AppTheme.primaryGreen,
            size: 20,
          ),
          const SizedBox(width: AppTheme.spacing8),
          Expanded(
            child: Text(
              'Suruka, P.O.W Mafemi Crescent, Abuja, Nigeria',
              style: AppTheme.body2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentTypeSection() {
    final documentTypes = ['Utility bill', 'Bank statement', 'Landlord reference'];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select the document type you want to upload',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        ...documentTypes.map((type) => Row(
          children: [
            Radio<String>(
              value: type,
              groupValue: _formData['proofOfAddressType'],
              onChanged: (value) {
                setState(() {
                  _formData['proofOfAddressType'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            Text(type),
          ],
        )),
      ],
    );
  }

  Widget _buildFileUploadSection(String key, String buttonText) {
    final hasFile = _formData[key] != null;
    
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        border: Border.all(
          color: hasFile ? AppTheme.primaryGreen : AppTheme.border,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radius8),
        color: hasFile ? AppTheme.primaryGreen.withOpacity(0.1) : null,
      ),
      child: Column(
        children: [
          Icon(
            hasFile ? Icons.check_circle : Icons.upload_file,
            color: hasFile ? AppTheme.primaryGreen : AppTheme.textSecondary,
            size: 40,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            hasFile ? 'Utility_bill.jpeg' : buttonText,
            style: AppTheme.body2.copyWith(
              color: hasFile ? AppTheme.primaryGreen : AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankDropdown() {
    final banks = ['Kuda', 'GT Bank', 'Zenith Bank', 'First Bank'];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bank',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        DropdownButtonFormField<String>(
          value: _formData['bankName'].isEmpty ? null : _formData['bankName'],
          decoration: InputDecoration(
            hintText: 'Select bank',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radius8),
            ),
          ),
          items: banks.map((bank) => DropdownMenuItem(
            value: bank,
            child: Text(bank),
          )).toList(),
          onChanged: (value) {
            setState(() {
              _formData['bankName'] = value ?? '';
            });
          },
        ),
      ],
    );
  }

  Widget _buildAccountVerification() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing12),
      decoration: BoxDecoration(
        color: AppTheme.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radius8),
        border: Border.all(color: AppTheme.success),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: AppTheme.success,
            size: 20,
          ),
          const SizedBox(width: AppTheme.spacing8),
          Expanded(
            child: Text(
              'Jimoh Adesina Abuabkri',
              style: AppTheme.body2.copyWith(
                color: AppTheme.success,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaceUploadSection() {
    final hasImage = _formData['faceImage'] != null;
    
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacing16),
          decoration: BoxDecoration(
            border: Border.all(
              color: hasImage ? AppTheme.primaryGreen : AppTheme.border,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(AppTheme.radius8),
            color: hasImage ? AppTheme.primaryGreen.withOpacity(0.1) : null,
          ),
          child: Column(
            children: [
              Icon(
                hasImage ? Icons.check_circle : Icons.upload_file,
                color: hasImage ? AppTheme.primaryGreen : AppTheme.textSecondary,
                size: 40,
              ),
              const SizedBox(height: AppTheme.spacing8),
              Text(
                hasImage ? 'Face image uploaded' : 'Upload image',
                style: AppTheme.body2.copyWith(
                  color: hasImage ? AppTheme.primaryGreen : AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: AppTheme.spacing8),
              Text(
                'A image showing your face',
                style: AppTheme.caption.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacing16),
        ElevatedButton.icon(
          onPressed: () {
            // Handle video upload
          },
          icon: const Icon(Icons.videocam),
          label: const Text('Upload video'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryGreen,
            foregroundColor: AppTheme.surface,
          ),
        ),
      ],
    );
  }

  Widget _buildCountryDropdown() {
    final countries = [
      'United state of america',
      'Nigeria',
      'Ghana',
      'Botswana',
      'South-Africa',
      'Turkey',
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Country',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        DropdownButtonFormField<String>(
          value: _formData['identityCountry'].isEmpty ? null : _formData['identityCountry'],
          decoration: InputDecoration(
            hintText: 'Select country',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radius8),
            ),
          ),
          items: countries.map((country) => DropdownMenuItem(
            value: country,
            child: Text(country),
          )).toList(),
          onChanged: (value) {
            setState(() {
              _formData['identityCountry'] = value ?? '';
            });
          },
        ),
      ],
    );
  }

  Widget _buildIdentityDocumentTypeSection() {
    final documentTypes = ['NIN', 'Passport', 'Voter\'s card'];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select the document type you want to upload',
          style: AppTheme.body2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        ...documentTypes.map((type) => Row(
          children: [
            Radio<String>(
              value: type,
              groupValue: _formData['identityDocumentType'],
              onChanged: (value) {
                setState(() {
                  _formData['identityDocumentType'] = value;
                });
              },
              activeColor: AppTheme.primaryGreen,
            ),
            Text(type),
          ],
        )),
      ],
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                // Handle save & exit
              },
              child: const Text('Save & exit'),
            ),
          ),
          const SizedBox(width: AppTheme.spacing12),
          Expanded(
            child: ElevatedButton(
              onPressed: _canContinue() ? _nextStep : null,
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }

  bool _canContinue() {
    switch (currentStep) {
      case ProfileStep.personalInfo:
        return _formData['firstName'].isNotEmpty &&
               _formData['lastName'].isNotEmpty &&
               _formData['email'].isNotEmpty &&
               _formData['rideType'].isNotEmpty &&
               _formData['experience'].isNotEmpty;
      case ProfileStep.emergencyContact:
        return _formData['emergencyFirstName'].isNotEmpty &&
               _formData['emergencyLastName'].isNotEmpty &&
               _formData['emergencyPhone'].isNotEmpty &&
               _formData['emergencyRelationship'].isNotEmpty;
      case ProfileStep.baseAddress:
        return _formData['baseAddress'].isNotEmpty;
      case ProfileStep.proofOfAddress:
        return _formData['proofOfAddressType'].isNotEmpty &&
               _formData['proofOfAddressFile'] != null;
      case ProfileStep.bankInfo:
        return _formData['accountNumber'].isNotEmpty &&
               _formData['bankName'].isNotEmpty;
      case ProfileStep.faceVerification:
        return _formData['faceImage'] != null;
      case ProfileStep.identityVerification:
        return _formData['identityCountry'].isNotEmpty &&
               _formData['identityDocumentType'].isNotEmpty &&
               _formData['identityFile'] != null;
    }
  }

  void _nextStep() {
    if (currentStep == ProfileStep.identityVerification) {
      _showSuccessModal();
      return;
    }

    final nextIndex = ProfileStep.values.indexOf(currentStep) + 1;
    setState(() {
      currentStep = ProfileStep.values[nextIndex];
    });
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _showSuccessModal() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(AppTheme.radius20),
              ),
              child: const Icon(
                Icons.shopping_bag,
                color: AppTheme.surface,
                size: 40,
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              'Thanks! Your profile have been submitted',
              style: AppTheme.headline4,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacing8),
            Text(
              'Our team will review your profile within 24-48 hours. You\'ll be notified once verified.',
              style: AppTheme.body2.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacing24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop(); // Go back to dashboard
                },
                child: const Text('Go to dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImagePickerDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Image'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _formData['profileImage'] = image.path;
        });
      }
    } catch (e) {
      // Handle error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  void _showCountryCodeDialog() {
    final countries = [
      {'name': 'Nigeria', 'code': '+234', 'flag': '🇳🇬'},
      {'name': 'United States', 'code': '+1', 'flag': '🇺🇸'},
      {'name': 'United Kingdom', 'code': '+44', 'flag': '🇬🇧'},
      {'name': 'India', 'code': '+91', 'flag': '🇮🇳'},
      {'name': 'Ghana', 'code': '+233', 'flag': '🇬🇭'},
      {'name': 'Kenya', 'code': '+254', 'flag': '🇰🇪'},
      {'name': 'South Africa', 'code': '+27', 'flag': '🇿🇦'},
      {'name': 'Canada', 'code': '+1', 'flag': '🇨🇦'},
      {'name': 'Australia', 'code': '+61', 'flag': '🇦🇺'},
      {'name': 'Germany', 'code': '+49', 'flag': '🇩🇪'},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppTheme.spacing16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              'Select Country',
              style: AppTheme.headline4,
            ),
            const SizedBox(height: AppTheme.spacing16),
            Container(
              constraints: const BoxConstraints(maxHeight: 400),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  final country = countries[index];
                  final isSelected = country['code'] == _selectedCountryCode;
                  
                  return ListTile(
                    leading: Text(
                      country['flag']!,
                      style: AppTheme.body1,
                    ),
                    title: Text(
                      country['name']!,
                      style: AppTheme.body1.copyWith(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      country['code']!,
                      style: AppTheme.body2.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    trailing: isSelected 
                        ? Icon(
                            Icons.check_circle,
                            color: AppTheme.primaryGreen,
                            size: 20,
                          )
                        : null,
                    onTap: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _selectedCountryCode = country['code']!;
                        _selectedCountryFlag = country['flag']!;
                        _selectedCountryName = country['name']!;
                        // Update phone number with new country code
                        final currentNumber = _formData['phoneNumber'].replaceAll(RegExp(r'^\+\d+'), '');
                        _formData['phoneNumber'] = '$_selectedCountryCode$currentNumber';
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
          ],
        ),
      ),
    );
  }
} 