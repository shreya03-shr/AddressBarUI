//
//  AddressManager.swift
//  practice UI
//
//  Created by Shreya Rangappagari on 26/02/26.
//

import Foundation

final class AddressManager {
    
    static let shared = AddressManager()
    
    private init() {}
    
    func loadAddresses() -> [AddressModel] {
        guard let url = Bundle.main.url(forResource: "addresses", withExtension: "json") else {
            print("Error: addresses.json file not found")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let addresses = try decoder.decode([AddressModel].self, from: data)
            print("Successfully loaded \(addresses.count) addresses")
            
            // DEBUG: Print first address
            if let first = addresses.first {
                print("First address:")
                print("   ID: \(first.id ?? -1)")
                print("   Line1: \(first.addressLine1 ?? "nil")")
                print("   Line2: \(first.addressLine2 ?? "nil")")
                print("   State: \(first.state ?? "nil")")
                print("   Pincode: \(first.pincode ?? "nil")")
            }
            
            return addresses
        } catch {
            print("Error loading addresses: \(error.localizedDescription)")
            print("Error details: \(error)")
            return []
        }
    }
}
