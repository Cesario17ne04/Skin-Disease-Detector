# AI-Based Offline Skin Disease Detector

An AI-powered mobile application designed to support the identification of common childhood skin diseases through image analysis. The system is being developed to operate offline, making it suitable for environments with limited internet connectivity.

## Project Overview

The project focuses on designing and implementing an offline skin disease detection system using deep learning and mobile application technologies.

The intended system will classify five common childhood skin diseases:

1. Chickenpox
2. Eczema
3. Impetigo
4. Scabies
5. Tinea (Ringworm)

The application is being developed using Flutter, while MobileNetV2 is being investigated as the deep learning architecture for image classification.

## Project Objectives

- Develop an AI-based model for classifying common childhood skin diseases.
- Collect and prepare labelled skin disease image datasets.
- Train and evaluate a CNN-based image classification model.
- Develop a user-friendly Flutter mobile application.
- Integrate the trained model using TensorFlow Lite.
- Enable offline image classification without requiring continuous internet connectivity.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Machine learning and data preparation |
| TensorFlow/Keras | Deep learning model development |
| MobileNetV2 | Image classification |
| Pandas | Dataset management |
| NumPy | Numerical processing |
| Scikit-learn | Dataset splitting and evaluation |
| Google Colab | Model training |
| Flutter | Mobile application development |
| Dart | Application programming |
| TensorFlow Lite | Planned offline model deployment |
| SQLite | Planned local data storage |

## Dataset Information

The current preliminary three-class experiment uses:

| Disease | Dataset Source |
|---|---|
| Eczema | PASSION |
| Scabies | PASSION |
| Tinea Corporis | SkinDisNet |

Current dataset size: **1,925 images**

The final project targets five disease categories. Additional chickenpox and impetigo data collection and verification are ongoing.

## Preliminary Model Results

A preliminary three-class MobileNetV2 experiment achieved:

- Test accuracy: **80.6%**
- Correct predictions: 220
- Incorrect predictions: 53
- Test images: 273

The model is still under development. These results are preliminary and do not represent the final five-class system.

## Mobile Application

The Flutter application prototype currently includes:

- Application interface and icon.
- Skin image selection functionality.
- Preliminary result display interface.

Actual model-based predictions, TensorFlow Lite integration and SQLite storage are still under development.

## Project Structure

The project contains the mobile application and supporting machine learning and dataset preparation work.

The exact folder structure may change as development continues.

## Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Python
- Git
- Android Studio or Visual Studio Code

### Clone the Repository

```bash
git clone https://github.com/Cesario17ne04/Skin-Disease-Detector.git
```

### Open the Project

```bash
cd Skin-Disease-Detector
```

### Install Flutter Dependencies

```bash
flutter pub get
```

### Run the Application

```bash
flutter run
```

## Research Context

This project is an academic research project undertaken as part of the Bachelor of Applied Computer Sciences programme at the Lilongwe University of Agriculture and Natural Resources (LUANAR).

**Research Case Study:** Kabudula Community Hospital, Lilongwe District, Malawi.

## Disclaimer

This application is being developed as a research prototype. Its predictions are not a substitute for professional medical diagnosis or clinical assessment.

## Author

**Nicklaus Cesario**

Bachelor of Applied Computer Sciences  
Lilongwe University of Agriculture and Natural Resources (LUANAR)

## Project Status

**In Development**
