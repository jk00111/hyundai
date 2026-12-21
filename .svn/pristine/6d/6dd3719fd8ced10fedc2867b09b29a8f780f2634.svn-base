package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm26Service;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.SessionCheck;
import iit.hdLims.util.egov.EgovProperties;

import java.util.UUID;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm26Controller {

	@Autowired
	private Cm26Service cm26Service;

	private static final Logger log = LogManager.getLogger();

	@RequestMapping("/rdmsViewer.lims")
	@ResponseBody
	public Object[] rdmsViewer(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		String userId = userInfoVO.getUserId();
		String uuid = UUID.randomUUID().toString();

		EgovMap map = new EgovMap();
		map.put("userId", userId);
		map.put("uuid", uuid);
		map.put("reqNo", request.getParameter("reqNo"));
		map.put("smpNo", request.getParameter("smpNo"));
		map.put("itmSeq", request.getParameter("itmSeq"));

		int r = cm26Service.rdmsViewer(map);
		Object[] ret = new Object[2];
		ret[0] = EgovProperties.getProperty("rdms.url");
		if (r == 0) {
			ret[1] = r;
		} else {
			ret[1] = uuid;
		}
		return ret;
	}

}
