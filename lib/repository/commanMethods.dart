import '../core/constant/app_svg.dart';

String getGenderIcon(String gender) {
  const genderIconMap = {
    'Male': AppSvg.male,
    'Female': AppSvg.female,
    'Non-Binary': AppSvg.nonBinary,
  };
  return genderIconMap[gender] ?? AppSvg.male; // Default to male if no match
}
