declare module '@apiverve/mcclookup' {
  export interface mcclookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface mcclookupResponse {
    status: string;
    error: string | null;
    data: MCCCodeLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface MCCCodeLookupData {
      count:    number | null;
      results:  Result[];
      notFound: any[];
  }
  
  interface Result {
      code:                       null | string;
      description:                null | string;
      rangeGroup:                 null;
      networkSpecific:            null;
      irsListed:                  boolean | null;
      category:                   null | string;
      categoryName:               null | string;
      irsReportable:              boolean | null;
      reportingException:         ReportingException;
      travelAndEntertainment:     boolean | null;
      travelAndEntertainmentType: null | string;
  }
  
  interface ReportingException {
      regulation: null | string;
      reason:     null | string;
  }

  export default class mcclookupWrapper {
    constructor(options: mcclookupOptions);

    execute(callback: (error: any, data: mcclookupResponse | null) => void): Promise<mcclookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: mcclookupResponse | null) => void): Promise<mcclookupResponse>;
    execute(query?: Record<string, any>): Promise<mcclookupResponse>;
  }
}
