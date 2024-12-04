 String calculateAge(int day, int month, int year) {
  // Get the current date
  DateTime currentDate = DateTime.now();

  // Create a DateTime object from the provided date (day, month, year)
  DateTime birthDate = DateTime(year, month, day);

  // Calculate the difference in years
  int age = currentDate.year - birthDate.year;

  // Adjust age if the current date hasn't reached the birthday yet this year
  if (currentDate.month < birthDate.month ||
      (currentDate.month == birthDate.month && currentDate.day < birthDate.day)) {
    age--;
  }
  return age.toString();
}