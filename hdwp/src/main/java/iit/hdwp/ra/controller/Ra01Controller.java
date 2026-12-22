package iit.hdwp.ra.controller;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.ra.service.Ra01Service;
import iit.hdwp.ra.vo.Ra01VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ra01Controller {
	@Autowired
	private Ra01Service ra01Service;

	/**
	 * 가접수 화면
	 * @return "/ra/ra0101I"
	 * @exception Exception
	 */
    @RequestMapping(value="ra0101I.hdwp")
    public String vrtlReqGa(HttpServletRequest request, Model model) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);

    	Map<String, String> map = new HashMap<String, String>();
    	map.put("userId", userVO.getUserId());
    	map.put("userNm", userVO.getUserNm());
    	map.put("deptCd", userVO.getDeptCd());
    	map.put("deptNm", userVO.getDeptNm());

    	HttpSession session = request.getSession(false);
		if(session != null){
			session.invalidate();
		}
    	model.addAttribute("vo", map);
        return "/ra/ra0101I";

    }

    /**
   	 * 시료 등록
   	 *
   	 * @param Ra01VO
   	 * @return List<Ra01VO>
   	 * @throws Exception
   	 * @retrun List<Ra01VO>
   	 */
   	@RequestMapping(value="vrtlReqSaveTemp.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqSaveTemp(HttpServletRequest request, @RequestBody Ra01VO ra01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra01VO);
   		return ra01Service.vrtlReqSaveTemp(egovMap);
   	}

}
