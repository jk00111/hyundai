package iit.hdLims.rs.controller;

import iit.hdLims.rs.service.Rs02Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Rs02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs02Service rs02Service;
}
