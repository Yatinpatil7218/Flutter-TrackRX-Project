
import 'package:flutter/material.dart';

class PatientModel {
  String PatientName;
  String PEmailId;
  String PatientAge;
  String patientURl;
  String Pid;


  PatientModel({
     required this.PatientName,
    required this.PEmailId,
    required this.PatientAge,
    required this.patientURl,
    required this.Pid,
  });
}