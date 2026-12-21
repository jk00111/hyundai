package iit.hdLims.om.controller;

import iit.hdLims.om.service.Om11Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Om11Controller {

	@Autowired
	private Om11Service om11Service;
}
