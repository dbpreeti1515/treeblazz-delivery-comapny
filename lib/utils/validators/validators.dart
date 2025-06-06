class Validator {
  // VALIDATE EMAIL
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? 'Enter a valid email address' : null;
  }

  // VALIDATE PASSWORD
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    } else if (value.length < 8) {
      return "Password must be at least 8 characters long";
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return 'Password must contain at least one number';
    } else if (!RegExp(r'(?=.*[@#$%^&+=])').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  // VALIDATE CONTACT NUMBER
  String? validateContactNo(String? value) {
    if (value!.isEmpty || value == null) {
      return "Please enter contact no";
    }
    if ( value.length < 10 || value.length > 20) {
      return "Please enter valid contact no";
    }
    return null;
  }

  // VALIDATE CONFIRM PASSWORD
  String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != valController) {
      return 'Passwords do not match';
    }
    return null;
  }

  // VALIDATE NULL VALUE
   String? nullValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    if (value.length > 20) {
      return 'Name must be at most 20 characters';
    }
    final validName = RegExp(r'^[a-zA-Z0-9 ]+$');
    if (!validName.hasMatch(value)) {
      return 'Only letters, numbers, and spaces allowed';
    }
    return null; // valid
  }




}
