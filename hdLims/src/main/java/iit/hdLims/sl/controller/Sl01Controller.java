package iit.hdLims.sl.controller;

import iit.hdLims.cm.vo.MenuVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sl.service.Sl01Service;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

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
public class Sl01Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl01Service sl01Service;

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
	@RequestMapping(value="sl/sl0101M.lims")
    public String sl0101M() throws Exception {
        return "/sl/sl0101M";
    }

	/**
	 * @Method selectListKdPrdlstCl
	 * @Date 2016. 6. 14.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사유형 조회
	 * @return List<EgovMap>
	 */
	@RequestMapping("sl/selectListKdPrdlstCl.lims")
	@ResponseBody
	public List<EgovMap> selectListKdPrdlstCl(HttpServletRequest request, @RequestBody EgovMap egovMap) throws Exception {
		return sl01Service.selectListKdPrdlstCl(egovMap);
	}

	/**
	 * @Method savePrdlst
	 * @Date 2016. 6. 14.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사유형 저장
	 * @return EgovMap
	 */
	@RequestMapping(value="sl/savePrdlst.lims", method=RequestMethod.POST)
	@ResponseBody
	public EgovMap savePrdlst(HttpServletRequest request, @RequestBody EgovMap EgovMap) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		EgovMap.put("userId", session.getUserId());
		sl01Service.savePrdlst(EgovMap);
		EgovMap.put("message", "success");
		return EgovMap;
	}
}
