package iit.hdLims.sl.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sl.service.Sl02Service;
import iit.hdLims.util.SessionCheck;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sl02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl02Service sl02Service;

	/**
	 * @Method sl0101M
	 * @Date 2016. 6. 14.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사유형 페이지 이동
	 * @return String
	 */
	@RequestMapping(value="sl/sl0201M.lims")
    public String sl0201M() throws Exception {
        return "/sl/sl0201M";
    }

	/**
	 * @Method selectListKdSpec
	 * @Date 2016. 6. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사기준 목록 조회
	 * @return List<EgovMap>
	 */
	@RequestMapping("sl/selectListKdSpec.lims")
	@ResponseBody
	public List<EgovMap> selectListKdSpec(HttpServletRequest request, @RequestBody EgovMap egovMap) throws Exception {
		return sl02Service.selectListKdSpec(egovMap);
	}

	/**
	 * @Method saveKdSpecs
	 * @Date 2016. 6. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사기준 목록 저장
	 * @return EgovMap
	 */
	@RequestMapping(value="sl/saveKdSpecs.lims", method=RequestMethod.POST)
	@ResponseBody
	public EgovMap saveKdSpecs(HttpServletRequest request, @RequestBody EgovMap EgovMap) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		EgovMap.put("userId", session.getUserId());
		sl02Service.saveKdSpecs(EgovMap);
		EgovMap.put("message", "success");
		return EgovMap;
	}

	/**
	 * @Method deleteKdSpecs
	 * @Date 2016. 6. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사기준 목록 삭제
	 * @return EgovMap
	 */
	@RequestMapping(value="sl/deleteKdSpecs.lims", method=RequestMethod.POST)
	@ResponseBody
	public EgovMap deleteKdSpecs(HttpServletRequest request, @RequestBody EgovMap EgovMap) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		EgovMap.put("userId", session.getUserId());
		sl02Service.deleteKdSpecs(EgovMap);
		EgovMap.put("message", "success");
		return EgovMap;
	}

}
