package iit.hdLims.util;

import com.fasterxml.jackson.databind.ObjectMapper;

public class CustomObjectMapper extends ObjectMapper {

	private static final long serialVersionUID = 3948656659543242985L;

	public CustomObjectMapper(){
		getSerializerProvider().setNullValueSerializer(new NullSerializer());
	}
}
