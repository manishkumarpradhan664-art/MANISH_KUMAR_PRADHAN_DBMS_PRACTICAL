// UNIT 5 PART B: Hospital Management System using MongoDB
// Student: Aditya Mohan | ERP: RU-25-10087
// Run: mongosh < hospital_db.js

// Selects the database; MongoDB creates it when the first collection is written.
use('HospitalDB');

// Clean the demo collections so the script can be executed again without duplicates.
db.patients.drop();
db.doctors.drop();
db.appointments.drop();

// Create the three requested collections.
db.createCollection('patients');
db.createCollection('doctors');
db.createCollection('appointments');

// At least five patient documents.
db.patients.insertMany([
  { patientId: 1, patientName: 'Aarav Sharma', age: 21, gender: 'Male', city: 'Raipur' },
  { patientId: 2, patientName: 'Diya Verma', age: 22, gender: 'Female', city: 'Bhilai' },
  { patientId: 3, patientName: 'Kabir Singh', age: 35, gender: 'Male', city: 'Durg' },
  { patientId: 4, patientName: 'Meera Patel', age: 29, gender: 'Female', city: 'Raipur' },
  { patientId: 5, patientName: 'Rohan Gupta', age: 41, gender: 'Male', city: 'Bhilai' }
]);

// At least five doctor documents.
db.doctors.insertMany([
  { doctorId: 101, doctorName: 'Dr. Neha Rao', specialization: 'Cardiology' },
  { doctorId: 102, doctorName: 'Dr. Arjun Das', specialization: 'Neurology' },
  { doctorId: 103, doctorName: 'Dr. Sana Khan', specialization: 'Dermatology' },
  { doctorId: 104, doctorName: 'Dr. Vivek Jain', specialization: 'Orthopedics' },
  { doctorId: 105, doctorName: 'Dr. Pooja Mehta', specialization: 'Pediatrics' }
]);

// At least five appointment documents.
db.appointments.insertMany([
  { appointmentId: 1001, patientId: 1, doctorId: 101, appointmentDate: ISODate('2026-12-22T10:00:00Z'), status: 'Booked' },
  { appointmentId: 1002, patientId: 2, doctorId: 103, appointmentDate: ISODate('2026-12-22T11:00:00Z'), status: 'Booked' },
  { appointmentId: 1003, patientId: 3, doctorId: 102, appointmentDate: ISODate('2026-12-23T09:30:00Z'), status: 'Booked' },
  { appointmentId: 1004, patientId: 4, doctorId: 104, appointmentDate: ISODate('2026-12-23T12:00:00Z'), status: 'Booked' },
  { appointmentId: 1005, patientId: 5, doctorId: 105, appointmentDate: ISODate('2026-12-24T14:00:00Z'), status: 'Booked' }
]);

// Add unique indexes to enforce unique application-level identifiers.
db.patients.createIndex({ patientId: 1 }, { unique: true });
db.doctors.createIndex({ doctorId: 1 }, { unique: true });
db.appointments.createIndex({ appointmentId: 1 }, { unique: true });

// READ: retrieve all patients and one patient by patientId.
db.patients.find().sort({ patientId: 1 });
db.patients.find({ patientId: 1 });

// UPDATE: change one patient's city.
db.patients.updateOne(
  { patientId: 2 },
  { $set: { city: 'Durg' } }
);
db.patients.find({ patientId: 2 });

// DELETE: insert a disposable demo document and delete only that document.
db.patients.insertOne({ patientId: 999, patientName: 'Temporary Demo Patient', age: 20, gender: 'Other', city: 'Demo' });
db.patients.deleteOne({ patientId: 999 });
db.patients.find({ patientId: 999 }); // expected: no document

// AGGREGATION: join appointments to patient and doctor documents, then show visit details.
db.appointments.aggregate([
  {
    $lookup: {
      from: 'patients',
      localField: 'patientId',
      foreignField: 'patientId',
      as: 'patient'
    }
  },
  { $unwind: '$patient' },
  {
    $lookup: {
      from: 'doctors',
      localField: 'doctorId',
      foreignField: 'doctorId',
      as: 'doctor'
    }
  },
  { $unwind: '$doctor' },
  {
    $project: {
      _id: 0,
      appointmentId: 1,
      patientName: '$patient.patientName',
      doctorName: '$doctor.doctorName',
      specialization: '$doctor.specialization',
      appointmentDate: 1,
      status: 1
    }
  },
  { $sort: { appointmentDate: 1 } }
]);

// Useful document counts for a final verification screenshot.
db.patients.countDocuments();
db.doctors.countDocuments();
db.appointments.countDocuments();
