# NanoBeacon iOS Software Development Kit Guide

* This SDK only support devices based on NanoBeacon.

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.For ease of understanding, let’s take a look at the related classes and the relationships between them.

`MKNNBCentralManager`：global manager, check system’s bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKNNBInterface`: When the device is successfully connected, the device data can be read through the interface in `MKNNBInterface `;

`MKNNBInterface+MKNNBConfig`: When the device is successfully connected, you can configure the device data through the interface in `MKNNBInterface + MKNNBConfig `;


## Scanning Stage

in this stage, `MKNNBCentralManager` will scan and analyze the advertisement data of NanoBeacon devices.

```
[MKNNBCentralManager shared].delegate = self;

- (void)mk_nnb_receiveBeacon:(NSArray <MKNNBBaseBeacon *>*)beaconList;
```


## Connection Stage

NanoBeacon devices are broadcast-only devices. The SDK only supports scanning and analyzing advertisement data, and does not provide device connection APIs.


# Get Started

### Development environment:

* Xcode9+， due to the DFU and Zip Framework based on Swift4.0, so please use Xcode9 or high version to develop;
* iOS14, we limit the minimum iOS system version to 18.0；

### Import to Project

Swift Package Manager

MKNanoBeacon is available through Swift Package Manager. To install it, simply add the following line to your Package.swift dependencies:

```swift
.package(url: "https://github.com/BeaconX-Pro/06-iOS-NanoBeacon-SDK.git", from: "0.0.1")
```

Or add it via Xcode: File → Add Packages... and enter the repository URL.

Then import the SDK header:

```objc
#import <MKNanoBeacon/MKNNBCentralManager.h>
```

### SDK only

If you only need the BLE communication SDK and do not want the built-in UI pages and assets, depend on the `MKNanoBeaconSDK` product instead. It contains only the SDK sources (Bluetooth central manager, base beacon and data parsing), without `MKBaseModuleLibrary`, `MKCustomUIModule` or `MKBeaconXCustomUI`.

```swift
.package(url: "https://github.com/BeaconX-Pro/06-iOS-NanoBeacon-SDK.git", from: "0.0.1")
```

Then declare the SDK-only product as a dependency of your target:

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "MKNanoBeaconSDK", package: "MKNanoBeacon")
    ]
)
```

And import the SDK header:

```objc
#import <MKNanoBeaconSDK/MKNNBCentralManager.h>
```

## Start Developing

### Get sharedInstance of Manager

First of all, the developer should get the sharedInstance of Manager:

```
MKNNBCentralManager *manager = [MKNNBCentralManager shared];
```

#### 1.Start scanning task to find devices around you,please follow the steps below:

* 1.Set the scan delegate and complete the related delegate methods.

```
manager.delegate = self;
```

* 2.you can start the scanning task in this way:

```
[manager startScan];
```

* 3.at the sometime, you can stop the scanning task in this way:

```
[manager stopScan];
```

#### 2.Connect to device



This SDK does not support connecting to devices.

#### 3.Get State

Through the manager, you can get the current Bluetooth status of the mobile phone. If you want to monitor the change of this state, you can register the following notification:

* When the Bluetooth status of the mobile phone changes，<font color=#FF0000 face="黑体">`mk_nnb_centralManagerStateChangedNotification`</font> will be posted.You can get status in this way:

```
[[MKNNBCentralManager shared] centralStatus];
```



# Change log

* 20250507 first version;
