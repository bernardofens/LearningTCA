//
//  ContactsFeature.swift
//  LearningTCA
//
//  Created by Bernardo Garcia Fensterseifer on 14/04/26.
//

import Foundation
import ComposableArchitecture


struct Contact: Equatable, Identifiable {
    let id: UUID
    var name: String
}


@Reducer
struct ContactsFeature {
    
    @ObservableState
    struct State: Equatable {
        var contacts: IdentifiedArrayOf<Contact> = []
        // @Presents var addContact: AddContactFeature.State?
        // @Presents var alert: AlertState<Action.Alert>?
        @Presents var destination: Destination.State? /// substitutes the @Presents above!
        var path = StackState<ContactDetailFeature.State>()
    }
    
    enum Action {
        case addButtonTapped
        // case deleteButtonTapped(id: Contact.ID) /// no longer needed
        // case addContact(PresentationAction<AddContactFeature.Action>)
        // case alert(PresentationAction<Alert>)
        case destination(PresentationAction<Destination.Action>) /// substitutes the PresentationAction's above!
        case path(StackActionOf<ContactDetailFeature>)
        @CasePathable
        enum Alert: Equatable {
            case confirmDeletion(id: Contact.ID)
        }
    }
    
    @Dependency(\.uuid) var uuid
    
    var body: some ReducerOf<Self> {
        
        Reduce { state, action in
            
            switch action {
                
            case .addButtonTapped:
                state.destination = .addContact(
                    AddContactFeature.State(
                        contact: Contact(id: self.uuid(), name: "")
                    )
                )
                return .none
                
            /// listens to the child parent though delegate
            /// taken care of by the dismiss Effect
            // case .addContact(.presented(.delegate(.cancel))):
            //    state.addContact = nil
            //    return .none
                
            /// listens to the child parent though delegate
            case let .destination(.presented(.addContact(.delegate(.saveContact(contact))))):
                // guard let contact = state.addContact?.contact
                // else { return .none }
                state.contacts.append(contact)
                // state.addContact = nil /// taken care of by the dismiss Effect
                return .none
                
            case let .destination(.presented(.alert(.confirmDeletion(id: id)))):
                state.contacts.remove(id: id)
                return .none
                
            case .destination:
                return .none
                
            case let .path(.element(id: id, action: .delegate(.confirmDeletion))):
                guard let detailState = state.path[id: id]
                else { return .none }
                state.contacts.remove(id: detailState.contact.id)
                return .none
                
            case .path:
                return .none
                
//            case let .deleteButtonTapped(id: id):
//                state.destination = .alert(
//                    AlertState {
//                        TextState("Are you sure?")
//                    } actions: {
//                        ButtonState(role: .destructive, action: .confirmDeletion(id: id)) {
//                            TextState("Delete")
//                        }
//                    }
//                )
//                return .none
                
            }
            
        }
        /// bota a ação do filho sobre o pai
        // .ifLet(\.$addContact, action: \.addContact) {
        //     AddContactFeature()
        // }
        // .ifLet(\.$alert, action: \.alert)
        .ifLet(\.$destination, action: \.destination) /// substitutes the ifLet's above!
        
        .forEach(\.path, action: \.path) {
            ContactDetailFeature()
        }
        
    }
    
}


extension ContactsFeature {
    
    @Reducer
    enum Destination {
        /// if needed another destination for this view (feature), just add it here!
        case addContact(AddContactFeature)
        case alert(AlertState<ContactsFeature.Action.Alert>)
    }
    
}


extension ContactsFeature.Destination.State: Equatable {
    /// apenas para conformar com o Equatable
}


/// allows us to reuse this logic in multiple places
extension AlertState where Action == ContactsFeature.Action.Alert {
    
    static func deleteConfirmation(id: UUID) -> Self {
        
        Self {
            TextState("Are you sure?")
        } actions: {
            ButtonState(role: .destructive, action: .confirmDeletion(id: id)) {
                TextState("Delete")
            }
        }
        
    }
    
}
