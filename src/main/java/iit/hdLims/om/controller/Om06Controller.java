package iit.hdLims.om.controller;

import iit.hdLims.om.service.Om06Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class Om06Controller {

	@Autowired
	private Om06Service om06Service;
}
