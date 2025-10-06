//
//  TestHelpers.swift
//  CriticalMoviesTests
//
//  Created by Phillip Baker on 9/27/21.
//

import XCTest
@testable import CriticalMovies

func executeRunLoop() {
    RunLoop.current.run(until: Date())
}

func response(statusCode: Int) -> HTTPURLResponse? {
    HTTPURLResponse(
        url: URL(string: "http://www.dummyurl.com/")!,
        statusCode: statusCode,
        httpVersion: nil,
        headerFields: nil
    )
}

var ruleInChileMovieFake = Movie(
    title: "â€˜The First Yearâ€™ Review: Allendeâ€™s Rule in Chile",
    isCriticsPick: true,
    byline: "Devika Girish",
    summary: "The French-language version of a 1971 documentary by Patricio GuzmÃ¡n is an extraordinary document of a nation in transition.",
    publicationDate: DateFormatter.iso8601Formatter.date(from: "2023-09-07 15:44:20 +0000"),
    url: "https://www.nytimes.com/2023/09/07/movies/the-first-year-review.html",
    image: "https://nytimes.com/images/2023/09/08/multimedia/07first-year-review-pfmw/07first-year-review-pfmw-superJumbo.jpg"
)

func jsonData() -> Data {
        """
    {
       "status":"OK",
       "copyright":"Copyright (c) 2024 The New York Times Company. All Rights Reserved.",
       "response":{
          "docs":[
             {
                "abstract":"The French-language version of a 1971 documentary by Patricio GuzmÃ¡n is an extraordinary document of a nation in transition.",
                "web_url":"https://www.nytimes.com/2023/09/07/movies/the-first-year-review.html",
                "snippet":"The French-language version of a 1971 documentary by Patricio GuzmÃ¡n is an extraordinary document of a nation in transition.",
                "lead_paragraph":"A few years before Patricio GuzmÃ¡n directed his tripartite masterpiece, â€œThe Battle of Chile,â€ about the events leading to the C.I.A.-backed military coup that toppled the socialist government of President Salvador Allende in 1973, the Chilean filmmaker made â€œThe First Yearâ€: an account of the inaugural 12 months of Allendeâ€™s rule. GuzmÃ¡n traveled through Chile, interviewing the working class about Allendeâ€™s socialist policies and accumulating a crackling portrait of hope and incipient change.",
                "print_section":"C",
                "print_page":"6",
                "source":"The New York Times",
    
                "multimedia":{
                   "caption":null,
                   "credit":null,
                   "default":{
                      "url":"images/2023/09/08/multimedia/07first-year-review-pfmw/07first-year-review-pfmw-articleLarge.jpg",
                      "height":442,
                      "width":600
                    },
                   "thumbnail":{
                        "url":"images/2023/09/08/multimedia/07first-year-review-pfmw/07first-year-review-pfmw-thumbStandard.jpg",
                        "height":75,
                        "width":75
                    },
               },
                "headline":{
                   "main":"â€˜The First Yearâ€™ Review: Allendeâ€™s Rule in Chile",
                   "kicker":"Criticâ€™s Pick",
                   "content_kicker":null,
                   "print_headline":"The First Year",
                   "name":null,
                   "seo":null,
                   "sub":null
                },
                "keywords":[
                   {
                      "name":"subject",
                      "value":"Documentary Films and Programs",
                      "rank":1,
                      "major":"N"
                   },
                   {
                      "name":"persons",
                      "value":"Guzman, Patricio",
                      "rank":2,
                      "major":"N"
                   },
                   {
                      "name":"glocations",
                      "value":"Chile",
                      "rank":3,
                      "major":"N"
                   },
                   {
                      "name":"persons",
                      "value":"Allende, Salvador",
                      "rank":4,
                      "major":"N"
                   },
                   {
                      "name":"creative_works",
                      "value":"The First Year (Movie)",
                      "rank":5,
                      "major":"N"
                   },
                   {
                      "name":"subject",
                      "value":"Politics and Government",
                      "rank":6,
                      "major":"N"
                   }
                ],
                "pub_date":"2023-09-07T15:44:20+0000",
                "document_type":"article",
                "news_desk":"Weekend",
                "section_name":"Movies",
                "byline":{
                   "original":"By Devika Girish"
                },
                "type_of_material":"Review",
                "_id":"nyt://article/76843cbf-0c66-57b0-8e8c-b814357c769d",
                "word_count":289,
                "uri":"nyt://article/76843cbf-0c66-57b0-8e8c-b814357c769d"
             }]
        }
    }
    """.data(using: .utf8)!
}
