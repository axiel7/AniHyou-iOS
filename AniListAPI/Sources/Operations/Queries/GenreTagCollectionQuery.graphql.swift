// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

nonisolated public struct GenreTagCollectionQuery: GraphQLQuery {
  public static let operationName: String = "GenreTagCollectionQuery"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query GenreTagCollectionQuery { GenreCollection MediaTagCollection { __typename id name isAdult } }"#
    ))

  public init() {}

  nonisolated public struct Data: AniListAPI.SelectionSet {
    @_spi(Unsafe) public let __data: DataDict
    @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

    @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { AniListAPI.Objects.Query }
    @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
      .field("GenreCollection", [String?]?.self),
      .field("MediaTagCollection", [MediaTagCollection?]?.self),
    ] }
    @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
      GenreTagCollectionQuery.Data.self
    ] }

    /// Collection of all the possible media genres
    public var genreCollection: [String?]? { __data["GenreCollection"] }
    /// Collection of all the possible media tags
    public var mediaTagCollection: [MediaTagCollection?]? { __data["MediaTagCollection"] }

    /// MediaTagCollection
    ///
    /// Parent Type: `MediaTag`
    nonisolated public struct MediaTagCollection: AniListAPI.SelectionSet {
      @_spi(Unsafe) public let __data: DataDict
      @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

      @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { AniListAPI.Objects.MediaTag }
      @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("id", Int.self),
        .field("name", String.self),
        .field("isAdult", Bool?.self),
      ] }
      @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        GenreTagCollectionQuery.Data.MediaTagCollection.self
      ] }

      /// The id of the tag
      public var id: Int { __data["id"] }
      /// The name of the tag
      public var name: String { __data["name"] }
      /// If the tag is only for adult 18+ media
      public var isAdult: Bool? { __data["isAdult"] }
    }
  }
}
