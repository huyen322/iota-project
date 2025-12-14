// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Movie Watchlist Contract
/// A shared object for managing moviewatchlist.
/// Rules:
/// - anyone can create and share a moviewatchlist
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module moviewatchlist::contract {
  /// A shared moviewatchlist object.
  public struct Moviewatchlist has key {
    id: UID,
    owner: address,
    movie_count: u64
  }

  /// Create and share a Moviewatchlist object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Moviewatchlist {
      id: object::new(ctx),
      owner: ctx.sender(),
      movie_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_movie(manager: &mut Moviewatchlist, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.movie_count = manager.movie_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_movie(manager: &mut Moviewatchlist, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.movie_count > 0, 1);
    manager.movie_count = manager.movie_count - 1;
  }

  /// Get count
  public fun get_movie_count(manager: &Moviewatchlist): u64 {
    manager.movie_count
  }
}
