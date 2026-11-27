#import <Foundation/Foundation.h>

%hook SearchResponse

+ (id)responseFromJSONDictionary:(NSDictionary *)json request:(id)request {
	NSMutableDictionary *output = [json mutableCopy];
	if (json[@"business_search_results"]) {
		output[@"businesses"] = [json[@"business_search_results"] valueForKey:@"business"];
		[output removeObjectForKey:@"business_search_results"];
	}
	if (json[@"ad_business_search_results"]) {
		output[@"ad_businesses"] = [json[@"ad_business_search_results"] valueForKey:@"business"];
		[output removeObjectForKey:@"ad_business_search_results"];
	}
	if (json[@"suggested_business_search_results"]) {
		output[@"suggested_businesses"] = [json[@"suggested_business_search_results"] valueForKey:@"business"];
		[output removeObjectForKey:@"suggested_business_search_results"];
	}
	return %orig(output, request);
}

%end