Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394773;
	b=C/3bwmFBR9Ed6ZuFFIEPWnbkTNW9tFTzdzEyFsx+Y64ON0YLQaF7pg7izKn7e6f8t7oZ
	 qPDRLy9TzJ5gwzO3Q+TaHxlcR5lEZ0mzZuP3J2JWjIhD9PN69+mX5mFXCHPZmh0qpE3fN
	 Wzrqaz/dzgbSLEFtRZ4BmUSi0gUbNVu2TfMmXfhLfVxFkYM0aKGaleUdkG2l4Qh2NKE7B
	 RrvLkM7Tb8buCy4jnAX5liULVRTR3o3e/DqfRwe7C791B7/aSP+jjhpde3465txPQpb9V
	 KhSfZRDOTB169xWMOJu9WJ5WmleqNjTnJSvOwZ7e0ENKwFKhKU93jr4whrJ0hRsP7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394773;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=NPhlZxDfAY+/rjR/pbx7SWKYbdfhWfUazjpRk+g+DRo=;
	b=l94Dy6giTDNlig1igM34JieFcrQ/Sz+zfyNkjrjMs/M99an9LzADjgQMB/Jw4J8mg/V6
	 lb6kbIF2184aT1Ev0LtAfHi8OeX8fOcin9bDa9BK15Oh35ZBDzhb18EWn7GjBehwg3x44
	 dUSz89KUjQ08K4b3FYMC5nuEOq41EocWjxsH4WDRL/sZ98NwvyFRP40i/5pDul7w411LK
	 Ylvu9mzLimKg1JNV0YHi6FTUrJVP2JWdmSQPMqgWLWBISyJvHitZKsnEUu+KWoFrbu+vq
	 tW6ECBxLf+sJ+a4h8czjE8hZBhh/xdM28j4ixwvUtZwzZd2l/ifgRWgYGkWId+lKK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=WbaKpjo7;
	arc=none smtp.remote-ip=57.103.77.161
Received: from outbound.st.icloud.com (st-2003c-snip4-11.eps.apple.com [57.103.77.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75124606A31F
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 18:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=WbaKpjo7
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPS id B822A18003B3;
	Sun, 27 Dec 2026 18:06:09 +0000 (UTC)
X-ICL-RepId: 01a2b8ae-70a7-7add-b5bc-6811480a6988
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798394772; x=1829930772; bh=NPhlZxDfAY+/rjR/pbx7SWKYbdfhWfUazjpRk+g+DRo=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=WbaKpjo71wsOnFcCH0QDRB6THpmeSPT8I7cDWbCJuIOvrv6O+sFVBEoYVZoHWPUnPTRsxlU926ah3ROQ20u91J+mSNYIdDX5HjKJ9C2c/2boJb5Gp8z56OgoAx+y9A0wlBjmCPpO+v0aPQveU2GTXmfLJT/MqzUhZJweBuUW9xvlUE64aBMMe3TZ0XGQ/aLGo/OrHAMINqcpe//Q+QYN/kdiZmylDgXz8jTFwUHJ7cFArRcK6e1rcg8h8etaNCnTGwAVAVro0MdVJcq5LdTifCkRqyiSPYJupzN7231bDc/OwQHYs+w+3piOAnGophyQIp/q5Up03BgCjxq7NpnbdQ==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPSA id EE27A18005E2;
	Sun, 27 Dec 2026 18:06:07 +0000 (UTC)
From: Dominik Frisch <dominik.a.frisch@icloud.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dominik Frisch <dominik.a.frisch@icloud.com>
Subject: [PATCH] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Sun, 27 Dec 2026 19:05:45 +0100
Message-ID: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=PN+aavqC c=1 sm=1 tr=0 ts=6b315392
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=K53Jce9BwCDhHY5M3ake:22 a=v3ZZPjhaAAAA:8 a=iZmk95xsRvUsERdmbeQA:9
X-Proofpoint-ORIG-GUID: wwRPsxujwxBvaQ_fIrFe5I5YAyufqaV9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfX29bzquj6w/Rt
 1x8rgB0fLbyuh7iVUKdG6IHPgvx6aO9WL6qB3yfI+NpdSz+1rEat067ieA8V4yV/07Mx4bonWKs
 5JDNM3+LXZ1hD3gXC8OGwLNAGE7eVoyRFaUu4xSptaRL1zAX2CKJ6800UbuNc48t3nN/2s9xvmu
 XQGYfKmcC9nVvlyxQYG/QnLcCWxxxXvMPc/jweTtUI0f2tC2HWc6P4w9glIJ9e0uh68SzMjZIDV
 iJ00hZiSs120pGb2ijbHypZbVGBtMXNYO5OqaCYSe1tKodlgrvA6hwKR1xFCupaK3GJZb/1bID9
 JOrfVQX/lVb06FxgPsCX0GMYWpQqYHVrNMSB1NC+KxQaZ2q+uZE4EI0PB4GH4I=
X-Proofpoint-GUID: wwRPsxujwxBvaQ_fIrFe5I5YAyufqaV9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfXyZft+zXsdowm
 czsd8xJH0Yazs6+KwShPKIF98Lo1nuUWCwRNkI2Pi9nyLACC/ySQMYCOuiq+5kSgDbAiOW7kjoF
 4pt4ffsJ+isbhcpum0o7JWm7hZVzJgQ=
X-JNJ: AAAAAAABWk6BSW2c4t/Q2fpBA2x6xnXBcYVkK4dKX+2DESMMMxKr6aUMN2n/MmDpiU84N1
 IkP+EGLNalBz2clOwsxJqHnA72CLhSjKClBIBbiovzYHdwLiVlJZ0n76uiOvch8NjUzHlN
 ANUUuaGON8PV3brPvHgY6xSwiP1QWMNTvhx/k9NB8Dl8y2Zp5eBd6EUiJz7PzUR/IP2K/V
 n8EdPRIJIlxyKE30jbt99NSQWMqk3TiNY6NzboufV+0U7MRxAy0RNwTp9JsKs/8kWyxvvE
 AlsyuGCK9CMkWKq3z1GJvdwHMh3mWZ9J0oQMs+o3DDeb7nHkQSOmFK5aHR8aWtYyWMcI/C
 8q2A3OJpm59ewu9CtTAqhkkWALu/OrHiMnPn9DxqDc7K3JjGg16IuFtM1+6gKyPxkf2ooX
 wdA7yPu9xg3QCWTvZhC6oESTZhs9FC31Otb4kONP0lWljQp3oBK+W1mpnc5evn/pLe1Nfx
 p1U+bA56MPTJOrPIcJc44ulSvZzLKuVWif1pDXzui1fC0ydnHv3P7tlJ75fvalSed1JtuT
 OkB3xgGCNibxKZPJ+684VJ+OX1HkFAenrOILfkrxhysh9BKQmLpHLm14ndTZ4qV7+lztCW
 JvLofNkcBQ5cdEbMxuX+LSDlFPmNsJlGrf+G+SVkItCZ5n8XNTiI9YHshAtUvHuwxDt2/Z
 ar5R5BSuXxYVU4WNwhic4HQmNhUvbwLVhp2MKYRJab5RcI2Mnan8AGUgxB5HJEEe+bFFUx
 tFQYMDb3FGdeRTRKZwxDWrqbVecLTRbum2/hxtZ/x14ejgKcd6MnX7M3nlggsnQzzbLivE
 yScKQkgdO4DuY4qk/zjmZP2/prgyRpcFEFhFyD5iaCzmgbej/evoyZZezSZ0qnncxC/26y
 IqSFhMG3W1S19wSiTEch//3HZtO1g9fl57v14SiJl3YNJOA1n5EBrbbxsB+naDU+j9E+CA
 PsZ/2wKK66kbPeR+9HbNYB4lkU3oauNX/V6+qQ6EGvaa5GZ65YhQskdjDIHQXgrmU5h+Is
 Rz7eTXqj+TGJsy1kiCupc82CeFZLqOpgmSl0l5yoPn4nw2DWct8Bt2aXScJu00no0Z08HH
 morwNc26SGi0Og9FFMnWh0w8RpZ2mBd8Z99H7eq4kPj4/ELw1efmIF7SD7HYLw==

A connect that returned -EINPROGRESS is retried when its poll entry wakes.
For AF_VSOCK that wakeup is often not about the connect: freeing the packet
that carried the request wakes writers through sock_wfree(). The retry then
finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
and io_uring completes the request with that error although the connection
is established a moment later.

io_connect() already handles -EBADFD and -EISCONN on such a retry. Treat
-EALREADY as -EINPROGRESS if this request started the connect, so that the
request goes back to waiting. A connect on a socket that something else is
already connecting still fails with -EALREADY.

On x86-64 with vsock_loopback, four processes with 2000 connects each got
-EALREADY for 7849 of 8000 before this change, and all 7849 connected
afterwards. With the change it is 0 of 8000. The same loop with epoll never
fails.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: 3fb1bd688172 ("io_uring/net: handle -EINPROGRESS correct for IORING_OP_CONNECT")
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
---
The test program follows as a reply.

 io_uring/net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 5753d2727..08bf382d8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1964,6 +1964,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 	file_flags = force_nonblock ? O_NONBLOCK : 0;
 
 	ret = __sys_connect_file(req->file, addr, connect->addr_len, file_flags);
+	/*
+	 * The poll wakeup that led to this retry may have been for something
+	 * else. AF_VSOCK, for one, wakes writers when the packet carrying the
+	 * connect request is freed. The connect is still pending then.
+	 */
+	if (ret == -EALREADY && connect->in_progress)
+		ret = -EINPROGRESS;
 	if ((ret == -EAGAIN || ret == -EINPROGRESS || ret == -ECONNABORTED)
 	    && force_nonblock) {
 		if (ret == -EINPROGRESS) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
