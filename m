Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512315;
	b=PEBRrxLwhxuT5iOacolewWFS1TDax1DpoVAHygI6Gr+vDO12v2a8ijL6BT8G4QAM6AHp
	 JLkyumkIrfv/2UFmOTWP7KMIoz7NozEQ0ZdBnFUuYNF/U1sCU4JF6wMLJrES7L15I+Yrm
	 fCoDWYpAUXY9qfHj/gwAb8SFpvKB35ACDwcMsRxD2ovaxmPSJPhL5t45K9EjYHjU8Wf1f
	 LjlwKvP7TakTBq9d80FW5LnPAyFmPaV4YO01P0IrOoZLGvpVTCaI8DQWDFM4k/zHGq4/E
	 PU1TbDtFAa4bbgsnN/t8EVUTR0vJhf0CVykyRy7goQAXcU1ahXuAqiKtrMyTzNdzjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kb8CSyjHLnztyUtAA80nKoMF9IU0/0DhMAEJZIu+JV4=;
	b=4RRfghcc9nTTwmHfxV37cv6MoHVDjb+eUT7BAYGNKkTpMRBbFH35S2KCwub85uc2I7TU
	 fpqc5p4xHU83OCIr4XtJyPBJngclxtPatzcQ/eddvm7W8dVt4rS//6F9yakJoUJz+1AOX
	 tS7LxNI2wHIHTmSpr7JS4Txt1FIhcX65RS9gSAZy5W291fEO5U/xQqnESgVyijQeeh48x
	 KkbC6TZAueDEDHcoPJGaRakAZjelT35cqy1XryptiBpQx6gbF5m49sb3Nhb5SpbufjPvi
	 9Ylj5xa2odDaUZJ/fp92wk7FfD5WAIQv+ckAa/vONWNMZkeLc6P4NAGMc2gN/QZwmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="HixK/eHu";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33257606A32F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33257606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HixK/eHu
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1292264fac.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512314; x=1797117114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb8CSyjHLnztyUtAA80nKoMF9IU0/0DhMAEJZIu+JV4=;
        b=HixK/eHuQyU4TH9uO6e689H2A7rimHe7RBNnHm66fqHiGUBMlX2xqwRMDDzcoJEj1L
         VezCz31T/R097nzXCNQVFVsQ5NXS6IyJVst24PfQ41yHTigX2dU7BYZ/nMvrGw/WaTgD
         suN5hHK7jI+6wkcgQiCJrtiCy5/BRuX7tDsVuJH4XZQf7uohevUZDWQJqgu94p4t6uVL
         jM4KyHZpkiWOXFnFZliAZyaPXwUYp11SmiqiXUG29I3LbL/qLpuUZ+PN8lSB8saWebTg
         gibT7hDZMh0b1EuV+xXqXIKx8iq91gpzscdoed+roai8j7bsBLRZu/oFdxLK4YurL8eT
         vqDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512314; x=1797117114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kb8CSyjHLnztyUtAA80nKoMF9IU0/0DhMAEJZIu+JV4=;
        b=0tNVUBOXGSwys3P7eDvBBXaUhoWwrODL3RLvvTfVsI8mRQmxmBwzJPD3RTSTxI1jxX
         aPvH0IfifKe9+B8jUvpe6gMrr1N3EFs/lVAGJKb5SaF6GGr/f+bhPlOnT18oM360m8bD
         nt4KWvHC/eONhVtkqqZiCuj0QAnyIZUoAaAjh2lEjmqBBGLxlijdOu2AlC53zO7lGY3Y
         HkeDwADbqfol8X5mPs/WzBHTo6DvLNNrorKmbGsQx6G59hQfdl4/fkKrzzNerzGx9kV+
         bFqn2c38zk90pexmKI6aPNWni1Lr1mFi2xWvJZ0KiUEXOoQZhETdMhzB0TUsh9uGX4hG
         VRnQ==
X-Gm-Message-State: APuU4Z/ACwIpkNJeehvOGKB+xEFiIbgoJNezh+ERv9KZdlbJUfAo8h2V
	lgBUxrn4Pz3aXbRIo2g2OjJDnGbhIrpHd/FXY5A/2NsyeNA+Tui3yp37ul1GBCDStX+kd8gKb9d
	/wiOl4t0=
X-Gm-Gg: AZFdTZcZ+bndbV9WOHjTIp/KMZqovxqR0l99Q3JslI4xAbppNKlon44FsVdYC6uXIMH
	o5hh7q73Il545TvKdxog7g2GjIRv/pke61r+TLNCopmy/40ljYR2mgLWPa+WrwFnSKkaMsexA0p
	CdwKo0lOwZHHx4tSflNQ/665nzCsPZpw+5kP2g0vFM5tfccy5FpIn+2m1NtbhVD1Oyg5J1u/k+e
	oHpcifaAZxFoqBYLDJIwis4bVKmckmieTJqs++CEkByjS+qA2iSBoYhSET9B405Qt5DruRkeoy6
	zQvu+5ABvtEwG9rUVk7IVX/HfbNgjHpMJEp2GnkAHnlDM3U3WLqrDHP2/ktjHbpXfU7HIYFAbUX
	umlcvq2cvDX0PCedOAntmW5h1awOgV6lAUpsW6jQlQA0fI5gWUv9zL1OHJDixewcEEy5/usJ7Fl
	ZJlAz87Z3ROFU0w9wst65E3fgyWpbNxd0m/itV20sSHRIme0mWEEyK+DAAg9fp/OjGqwwkzJ5I4
	EdgHIjXUTuF2PGt5wfFPtWVTYi42mqSHbZovX/sx7tH5R2LSw61AzwrJo+mEbEcxvuPtRNs3s47
	/6yX1Kxk299JHWUojROMcPdLdaJkgFsGgYDCfNhT3bOM0AZtw27z2Yq3q+KiNcbdL5abcKP+4pf
	ckTqKmzA+4GP++LG87Qz9P54RXbaTCDnnOJ1O
X-Received: by 2002:a05:6808:1496:b0:575:7930:e650 with SMTP id 5614622812f47-57f208b3253mr6317883b6e.54.1796512314187;
        Sat, 05 Dec 2026 15:11:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 02/14] io_uring/net: don't copy msg_name on a recvmsg retry
Date: Sat,  5 Dec 2026 23:11:35 +0000
Message-ID: <20261205231147.4095031-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit bbdf19889585f036692a0c77a1402a37cf07c417 upstream.

IORING_OP_RECVMSG with MSG_WAITALL can write past the end of the user's
msg_name buffer, if a partial receive is retried and the source address
is longer than the buffer.

msg_namelen is an in/out field: move_addr_to_user() reads the size of
the buffer from it, and then stores the untruncated length of the
address there. So the size is valid for one call to ____sys_recvmsg()
only. But io_recvmsg() passes the same umsg and uaddr again when it
retries a partial receive, and nothing restores msg_namelen in between:

    msg_namelen = 16, AF_UNIX source address of 110 bytes

                 size read    bytes copied    msg_namelen stored
    receive 1    16           16              110
    receive 2    110          110             110

If the copy in the retry faults, the result of the request lacks the
data that the retry took off the socket. A retry that hits EOF has no
address, so it stores a msg_namelen of 0 while the buffer holds the
address. And an address that is longer than the one before it is
truncated to the length of the one before.

The fix used here is to copy the address out with the first part of the
data only, and to leave msg_name and msg_namelen alone in the retries.

The address is now that of the first part of the data and no longer that
of the last part. The two differ only if the source address changes
within one request: on an unconnected SOCK_SEQPACKET socket that
receives from several peers, or if an AF_UNIX peer binds between two
parts. A program that passes a msg_namelen smaller than its buffer got
the whole address from the second receive on, and now gets the truncated
address, as from recvmsg(2).

The retries also no longer reach audit_sockaddr(), so with an audit rule
for IORING_OP_RECVMSG the event of the retry that completes the request
can lack its SOCKADDR record. The event that keeps the record is that of
the first partial receive, which audit logs as failed with -EAGAIN.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index f9ec1e709ef8..fa70b07b73f8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1114,6 +1114,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret > 0 && io_net_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

