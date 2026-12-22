package iit.hdwp.sc.controller;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sc.service.Sc06Service;
import iit.hdwp.sc.vo.Sc06VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sc06Controller {
	@Autowired
	private Sc06Service sc06Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * ATP 마스터 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc06.hdwp")
    public String sc06(Model model, Sc06VO sc06VO) throws Exception {
    	model.addAttribute("sc06VO", sc06VO);
        return "/sc/sc0601C";
    }
    /**
	 * ATP 마스터 목록 조회
	 *
	 * @param Sc06VO
	 * @return List<Sc06VO>
	 * @throws Exception
	 * @retrun List<Sc06VO>
	 */
	@RequestMapping("sc/selectAtpSpecList.hdwp")
	@ResponseBody
	public List<Sc06VO> selectAtpSpecList(HttpServletRequest request, Sc06VO sc06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc06VO);
		return sc06Service.selectAtpSpecList(egovMap);
	}
	/**
	 * ATP 마스터 목록 저장
	 *
	 * @param Sc06VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sc/sc0601CSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0601CSave(HttpServletRequest request, @RequestBody Sc06VO sc06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc06VO);
		return sc06Service.sc0601CSave(egovMap);
	}

}
