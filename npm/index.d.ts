declare module '@apiverve/costliving' {
  export interface costlivingOptions {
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

  export interface costlivingResponse {
    status: string;
    error: string | null;
    data: CostofLivingData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CostofLivingData {
      searchedLocation: null | string;
      region:           null | string;
      regionName:       null | string;
      areaType:         null | string;
      costIndex:        number | null;
      description:      null | string;
      components:       Components;
      housing:          Housing;
      dataYear:         number | null;
      source:           null | string;
      cpi:              number | null;
      usAverageCPI:     number | null;
      period:           null | string;
      cpiRegion:        null | string;
      note:             null | string;
  }
  
  interface Components {
      goods:         number | null;
      housing:       number | null;
      utilities:     number | null;
      otherServices: number | null;
  }
  
  interface Housing {
      medianRent:            number | null;
      medianHomeValue:       number | null;
      medianHouseholdIncome: number | null;
      rentToIncomePct:       number | null;
      acsYear:               number | null;
  }

  export default class costlivingWrapper {
    constructor(options: costlivingOptions);

    execute(callback: (error: any, data: costlivingResponse | null) => void): Promise<costlivingResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: costlivingResponse | null) => void): Promise<costlivingResponse>;
    execute(query?: Record<string, any>): Promise<costlivingResponse>;
  }
}
