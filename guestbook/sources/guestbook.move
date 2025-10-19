module guestbook::guestbook;

use std::string::String;

const Ms_MAX: u64 = 280;

const EInvalidMessageLength: u64 = 0;

public struct Message has store {
    sender: address,
    content: String,
}

public struct Guestbook has key, store {
    id: UID,
    messages: vector<Message>,
    no_of_messages: u64,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        messages: vector::empty<Message>(),
        no_of_messages: 0,
    };
    
    sui::transfer::share_object(guestbook);
}

public fun post_message(guestbook: &mut Guestbook, message: Message) {
    vector::push_back(&mut guestbook.messages, message);
    guestbook.no_of_messages = guestbook.no_of_messages + 1;
}

public fun create_message(message: String, ctx: &mut TxContext): Message {
    assert!(std::string::length(&message) <= Ms_MAX, EInvalidMessageLength);

    Message {
        sender: ctx.sender(),
        content: message,
    }
}