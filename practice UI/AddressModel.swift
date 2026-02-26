//
//  AddressModel.swift
//  practice UI
//
//  Created by Shreya Rangappagari on 25/02/26.
//

// TODO: let -- error var -- no error ?
import Foundation

final class AddressModel: Codable {
    var id: Int?
    var addressLine1: String?
    var addressLine2: String?
    var state: String?
    var pincode: String?
    
    /*  init(id: Int? = nil,
     addressLine1: String? = nil,
     addressLine2: String? = nil,
     state: String? = nil,
     pincode: String? = nil) {
     self.id = id
     self.addressLine1 = addressLine1
     self.addressLine2 = addressLine2
     self.state = state
     self.pincode = pincode
     }
     */
}
