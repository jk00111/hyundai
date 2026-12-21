package iit.hdLims.sm.controller;

import iit.hdLims.sm.service.Sm09Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Sm09Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm09Service sm09Service;
}
